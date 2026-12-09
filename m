Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830354;
	b=uX1jEgEG6Bq2U22R5ILtJPI1SDCmZps/X6g3i8ObS/BWy1p/r8VdglLly9PsccXHLnpY
	 iSgCw56kWPhZiqySEURFysMOz/reWl9DlJ+S24UibtEFKbrWhhws9nfaAlxvOFuUz1ogj
	 jnedgzJRONSYI9N5ggt2zTiCdTf0IPXWuGkYPdbs4J+pqRqeG0ZMRiY9JybOj3G8OWBD0
	 Hvphu7mrlJRKNOsf9Ni+i7GKDNTd6obh6Qr/c0fXfV8ib0frCJeHLvfWBSxvvVH6IsOG2
	 pCJMgbm/y2Hxbu8pQg1YTjmUlBd4BW9XVRJzHWnttuDUMfVUbhc2bCNrNZ0juzWNqrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830354;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gkIDz+sLMSqRcrLphjOq3f/KWCYJQHBSrJ+vo8EePQk=;
	b=KSo+KqeQLjaj5eU+tkTdmygQBkSZK3qqyf+K2kRuhQ8sqmx2D9iHuwKy1AuFx02RAUU2
	 oM10NjtbGl6h0FozUbnedwNew5Uf3z0XjePcRxPca2eDuhFj6IxuWDejJXN742qVLJUMW
	 ZJxtaisiFGn+GwwaG3TX30QwS1TQsrpaBfHOhIj/3JHuRYZC8yULFMCkUnfiQxAYaE3H+
	 ZoUIi12AtfEIP3ARIx2kv+3lDAeGNAR8NMYIHqG1IiFsRRQwGRmJIcWGjU6t5wznuO5KZ
	 mvkfB3CEhvxGarzBEsjqbrK08NcSZRRhC7MnhhTufrHiDd3fhL89rhry+fgHleWxb8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=de5rn5x27zgevfuaveyke6xsoq.protonmail2 header.b="O2/pNgRh";
	arc=none smtp.remote-ip=109.224.244.30
Received: from mail-24430.protonmail.ch (mail-24430.protonmail.ch [109.224.244.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03BB606A31D
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 15:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D03BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=de5rn5x27zgevfuaveyke6xsoq.protonmail2 header.b=O2/pNgRh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=de5rn5x27zgevfuaveyke6xsoq.protonmail2; t=1796830343;
	x=1797089543; bh=gkIDz+sLMSqRcrLphjOq3f/KWCYJQHBSrJ+vo8EePQk=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=O2/pNgRhQjTLTGwU+uZZjKLJJE1YRnNL5R1WjY3SwHV/paxSdUQ5ZyFtwIFx2I39v
	 7u4v3OYyMJUxhVYrycllTKfRqhEYUHrzsE3cbJDeT5RT0SFo5JFJOwiZMoByckXhbe
	 FNxvgPdJkGZB4hFmUzCkgOc4+03BQHZ7Vw7e0NkhaJf8LhmocrAcy9Q/U9sAE4ta9f
	 h8D/hHiFkm2989w9SYycaf78YreUYIahqxmVAYlM3iY42JTNyNX6JlyCnePmCPifbB
	 zfsTWPgmV8dGnRX/zJPHnDPZST/2+UAfqQwuMaHnIzMtAeYPuzxLwLx29r3KRlLP/B
	 Rp0ax/lBy6toQ==
Date: Wed, 09 Dec 2026 15:32:19 +0000
To: "dave.jiang@intel.com" <dave.jiang@intel.com>
From: contectforbusiness@proton.me
Cc: "djbw@kernel.org" <djbw@kernel.org>, "dmaengine@vger.kernel.org" <dmaengine@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] dmaengine: ioat: reject non-memory BAR0 in ioat_pci_probe()
Message-ID: <9Jb7qY-A95HwYYMEqnbWO3VxkdYe6OOPmzpz9gz8RnTzSTr4gDxaCpEjCqDydRlYAKgQKKbjOTih8yWkYrOqJuaJfeHgx1sXmRwDcKJw5_8=@proton.me>
Feedback-ID: 147676893:user:proton
X-Pm-Message-ID: 386a56d2567492abc5d68d99d9d38aafec7bf727
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

ioat registers are MMIO, but pcim_iomap_regions() accepts an I/O port BARas=
 well: pci_iomap() then returns an ioport cookie (port + PIO_OFFSET)
which the raw readb()/writel() accessors dereference as a pointer.

A user can bind the driver to any PCI device through driver_override;
when BAR0 is an I/O port BAR, the first register access in probe faults:

=C2=A0 BUG: unable to handle page fault for address: 00000000000101f8
=C2=A0 RIP: 0010:ioat_pci_probe+0x89/0xbc0 [ioatdma]
=C2=A0 CR2: 00000000000101f8

(0x1f0 is the I/O port, 0x10000 the PIO offset, 0x8 IOAT_VER_OFFSET.)

Reject a BAR0 that is not memory-mapped and large enough for the version
register before mapping it.

Reported-by: syzbot+79a6b3f7a8df01f58774@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3D79a6b3f7a8df01f58774
Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>
---
Reproduced and verified in QEMU (GitHub Actions, kernel 7.4.0-rc6 at
36727e33dc6a):
=C2=A0- baseline: oops in ioat_pci_probe, CR2=3D0x101f8 for I/O BAR0 at por=
t 0x1f0
=C2=A0- with this patch: probe rejects the device (-ENODEV), no oops
CI evidence: https://github.com/thisisforlearn/kernel-bug-hunt/actions/runs=
/48327644004

=C2=A0drivers/dma/ioat/init.c | 11 +++++++++++
=C2=A01 file changed, 11 insertions(+)

diff --git a/drivers/dma/ioat/init.c b/drivers/dma/ioat/init.c
index a57024c..9ec311d 100644
--- a/drivers/dma/ioat/init.c
+++ b/drivers/dma/ioat/init.c
@@ -1355,6 +1355,17 @@ static int ioat_pci_probe(struct pci_dev *pdev, cons=
t struct pci_device_id *id)
=C2=A0 if (err)
=C2=A0 return err;

+ /*
+ * ioat registers are MMIO. =C2=A0pci_iomap() returns a tiny ioport cookie
+ * for an I/O port BAR, which readb()/writel() cannot dereference, so
+ * refuse anything that is not a memory BAR0 big enough for the
+ * version register.
+ */
+ if (!(pci_resource_flags(pdev, IOAT_MMIO_BAR) & IORESOURCE_MEM))
+ return -ENODEV;
+ if (pci_resource_len(pdev, IOAT_MMIO_BAR) < IOAT_VER_OFFSET + 1)
+ return -ENODEV;
+
=C2=A0 err =3D pcim_iomap_regions(pdev, 1 << IOAT_MMIO_BAR, DRV_NAME);
=C2=A0 if (err)
=C2=A0 return err;
