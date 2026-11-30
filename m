Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055868;
	b=032g9IKwOQylsyOmK+t/1OrVwe2WoN5CPm/9GpkselLxa5RXd5HQ7J8sK71RPAdkcEt6
	 zlrHTz3fnfLcKelbUNXJS2PzGtKM7a973GS1c9pVXmE1/JQd+UBd2rJP7TQGl2i0LU8Cf
	 aFwB57VNoozg36wL8M56A525AohonnnuPLWI4EAWicxGD3S+QmJ20IWTWOh8ZzulhVIu/
	 JxPj4y7P4iJof7EYOy/JdWjMDIjX9IiHy/0dTiLoaPz8CAdIerYLdgREaSuZJ8JcVwQhI
	 Gru08Wtsa1PAKK89S0XuDO4Xc16fH3u54C39YotSous4z4uPCMkw8ZbYbbwD4lZh1SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055868;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2NM9I2N/InAe3ycQH8G8bMMin78asf26kL5ZsQUQkLw=;
	b=u4WQJbZ//LpTzz/xbb6UfBRGfoQrP6HBxhXInyumIUg53NJT3mZBnfkqSJb60ifTIfDy
	 nAVl+Kz48lgWFOBr7VFkVi32aCcR4b/MpAvj7+cER2s+Bi6pZiwe//+3IA5h44kmDJygR
	 XgMjQ9AwWY5U6l2xXiP16dfozJgRH3QvakO3d17bSFVF6jAyQrV6pgdDb23gZxYKi9e7E
	 lu4VzP8+uQLQo0Pg9J8oZF4VgxuPOfAP7fhXkiLttcNaQ0mcDOH2tcD+wYTM4jJio1h1n
	 eQDO/EKokKBPitPTudC9QmKuWijJgswTJFzc1YLP82noSrsZZKd8wmfZ/nBk3z467dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B768606A329
	for <dmaengine@vger.kernel.org>; Mon, 30 Nov 2026 16:24:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A656D1F00897;
	Mon, 30 Nov 2026 16:24:27 +0000 (UTC)
From: Dave Jiang <dave.jiang@intel.com>
To: dmaengine@vger.kernel.org
Cc: Frank.Li@kernel.org,
	vkoul@kernel.org,
	syzbot+79a6b3f7a8df01f58774@syzkaller.appspotmail.com
Subject: [PATCH] dmaengine: ioat: reject a non-memory BAR 0 in probe
Date: Mon, 30 Nov 2026 09:24:25 -0700
Message-ID: <20261130162425.4155575-1-dave.jiang@intel.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ioat_pci_probe() reads the version register from BAR 0 with readb().
If the device's BAR 0 is an I/O port BAR, pci_iomap() returns a port
cookie rather than an MMIO address, and readb() faults on it.

Normal ID matching never binds such a device, but driver_override
can. Return -ENODEV if BAR 0 is not a memory BAR.

Reported-by: syzbot+79a6b3f7a8df01f58774@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=79a6b3f7a8df01f58774
Signed-off-by: Dave Jiang <dave.jiang@intel.com>

---

It's a defensive measure more than anything. Reproduced by forcing the
ioatdma driver onto a different PCI device. Will not add a Fixes tag.
---
 drivers/dma/ioat/init.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/dma/ioat/init.c b/drivers/dma/ioat/init.c
index a57024c4b066..48b855d5deff 100644
--- a/drivers/dma/ioat/init.c
+++ b/drivers/dma/ioat/init.c
@@ -1355,6 +1355,9 @@ static int ioat_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	if (err)
 		return err;
 
+	if (!(pci_resource_flags(pdev, IOAT_MMIO_BAR) & IORESOURCE_MEM))
+		return -ENODEV;
+
 	err = pcim_iomap_regions(pdev, 1 << IOAT_MMIO_BAR, DRV_NAME);
 	if (err)
 		return err;

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.54.0

