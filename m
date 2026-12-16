Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448262;
	b=lwWJafl757ZDteMDH17GfUlCGc0ZUh6Z6Mhc0XtGGmpWUGXudNqLgeXaN/dpNyazVcmq
	 67lofmilol2v7Yns62Xcf5xkk8X1IzayTt95mBEINVXdJ9FFHK2N3s9qg8aXpS56Vnodu
	 QRtMm9GmfK6JkHOvrJJ0C1zDMmUxQEhWWZXC9HKMxbFs6pWMC8eIOL8+fkkmIEzrVfSBF
	 ucDPjJQ7wDFK2Z+oGIL1bUGIXGSsWqnQ3jQHX/Q09d+69mbrRjOSaBKKKs/P00SuQFzDd
	 dfCBzfZOiCxwGIGbtNY41fIcnUJV2E/qYOBFJ3EbNZgTCc8/maYQ89lh+SK5Wja0Gvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448262;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XiT4fxzpTcXfT1qbuMc3W5NpwkJV3QH+nWH9U/vhFKI=;
	b=mml+TvD9EjmMjMVlqPnrdWUPeu6k7+0nQc2zeZpgXNYI7XWLxYugXIYmtuFRcL/rpOXS
	 mD70ze2qXtlXDIkUEf/wr1IEn3b6w6nG6MNRjc9Pz+KjKxZM8al+WGoS2FZ/d4PFHczmH
	 OBCyHux+kXOt23L/oe9pJTTnNpzQTJDyOoE/3KT1vLSHDHkDVWN18gYcTAijWvTkhuAxx
	 sVS38hQQkU/Nco5wmAL7j9GuB4imiAE38rDOPB9cf0TybTbY5cIPTEj6gf90GV8CxU0WJ
	 1FIF52gwit60CQSt6sC55ZuiCxKKL04xXSbZonAtwjjiJPE5GKBCKGsD6EJBwIX21yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoM99Fbm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D961606A334;
	Wed, 16 Dec 2026 19:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoM99Fbm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13501F01562;
	Wed, 16 Dec 2026 19:11:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448261;
	bh=XiT4fxzpTcXfT1qbuMc3W5NpwkJV3QH+nWH9U/vhFKI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aoM99FbmiEVJIOLOs+qkLYdHNjFVzfvG2lAJy4vc4d/0wsogaK9jORo0OSWqz3vwz
	 4KlqOpuW7vuGkh+XHzEuUx3CP5Go1YaPg5L2FxFwdrkovkHZDxKHtuCc5q6d15yx9U
	 9t0Fy+C4VmgMbs6NCp3bJa+haL9nVhN6pPtxc1Sps7ml6JcH//bWb+p6xZCsqG/Y28
	 1PG+TQjR1xF5RmreLANPLxuOxxB4hEXwqPJGB6doxU0ShL4dKtr2dU4FNM1iK2q/MP
	 XQXgLAkDL/ZOssHepj7pdfZa7eCxQdgE8sCNMpcygDPOG6YeqNm98ECacMc9Vd8I27
	 sf68WBhpNmg5g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Sylvain Munaut <tnt@246tNt.com>,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v4 6/8] dmaengine: bestcomm: Check rh_create() return value in bcom_sram_init()
Date: Wed, 16 Dec 2026 19:09:09 +0000
Message-ID: <20261216191002.2963792-7-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216191002.2963792-1-lee@kernel.org>
References: <20261216191002.2963792-1-lee@kernel.org>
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

bcom_sram_init() calls rh_create(4) and stores the result in
bcom_sram->rh without checking IS_ERR().  If rh_create() fails with
-ENOMEM, the error pointer is passed to rh_attach_region() and later
dereferenced.

Check IS_ERR(bcom_sram->rh), unmap bcom_sram->base_virt, free
bcom_sram, reset the global pointer to NULL, and propagate the error
code.

Closes: https://sashiko.dev/#/bug/linux-441236cc-6f66-46a2-af5b-a6a85d0f296c
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Drop Fixes and Stable tags per Vinod Koul
 - Rebase onto latest linux-next (no functional change)

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - No changes

 drivers/dma/bestcomm/sram.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/dma/bestcomm/sram.c b/drivers/dma/bestcomm/sram.c
index d33e0f931682..24bdc06de250 100644
--- a/drivers/dma/bestcomm/sram.c
+++ b/drivers/dma/bestcomm/sram.c
@@ -88,6 +88,10 @@ int bcom_sram_init(struct device_node *sram_node, char *owner)
 
 	/* Create an rheap (defaults to 32 bits word alignment) */
 	bcom_sram->rh = rh_create(4);
+	if (IS_ERR(bcom_sram->rh)) {
+		rv = PTR_ERR(bcom_sram->rh);
+		goto error_unmap;
+	}
 
 	/* Attach the free zones */
 	regaddr_p = NULL;
@@ -111,6 +115,8 @@ int bcom_sram_init(struct device_node *sram_node, char *owner)
 
 	return 0;
 
+error_unmap:
+	iounmap((void __iomem *)bcom_sram->base_virt);
 error_release:
 	release_mem_region(res.start, resource_size(&res));
 error_free:
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

