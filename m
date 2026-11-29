Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.2.82.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982516;
	b=iaBdAMCbX8FwVKjjFu0KU5t4VQ4dVE898IwimSpX2locRYhZZF7NPkwQWgZ8gI/oSwhH
	 n8O7mUudqeIYt78QZkADcs2KJtzfEhQKKNY49CBcE9NgJfDHyT6c0DW7VXuptY5sM4+e8
	 1CO/yWGY+46v0pfnjn3rBY6DOIGsXkA5quK1tAb6opEXqlhZefouFWF1hCjZxNZX/M9tY
	 E03XOcEp5AfsykwOJIHqwdMZyUVAsq3zzI6W7hLsOTLehHMRDUX535Hf0RJOmy/JWZ/ZU
	 cMis0y7JHy/7GmM92LoG8EH6YjSqzc41XCialmbgKBr7RGKvnpEy0aV+ILAyNXOgWiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982516;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=00N670P2vky2YhvgaotKd12B6fd2od54UnZabCuagtk=;
	b=LUzS/XBqbhSxZSWKbz7mTOp81qSAwfstmTF8qoooPvOlkKn9tHpfFgsjs2ogA+sEefCI
	 A8N2djM/z+Xt7gZFMJQOipg5IuhoyfV5ZesEaUqTsPFhwSRTtSopfmBSq/2z3Kng/97M+
	 llSPi8jXAcSAslOxErfVrs+weChD9cL7fyjb5VZXM3fD2fx1wXV3m/FrQ5saF7p82nCrY
	 0iBjC/x94swVHXyor10vxlM40/1G7Vp0d/Y37oAC0OfLEZsIM6CvSRvv7LdoYK/ED6ezN
	 MV4RaY54uyvUQa4hDl42j/+AeNLiDDBzQFIGcKVgb3NAdgID6QsLIZF5Xr3MRWYzv3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.pl;
	spf=pass smtp.mailfrom=yahoo.pl;
	dkim=pass header.d=yahoo.pl header.i=@yahoo.pl header.a=rsa-sha256 header.s=s2048 header.b=X5oWZ7vx;
	arc=none smtp.remote-ip=34.2.82.16
Received: from sonic.asd.mail.yahoo.com (sonic-euwe1-0017.asd.mail.yahoo.com [34.2.82.16])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EEA1606A327
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 20:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EEA1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.pl header.i=@yahoo.pl header.a=rsa-sha256 header.s=s2048 header.b=X5oWZ7vx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.pl; s=s2048; t=1795982513; bh=00N670P2vky2YhvgaotKd12B6fd2od54UnZabCuagtk=; h=From:To:Cc:Subject:Date:In-Reply-To:References:Content-Type:From:Subject:Reply-To:Content-Type; b=X5oWZ7vxR5xhpHta/e/bX9pO3YGohMk0ey8ZQ4KC8BttS1phGa8NJ1KsvCDiNj5mz8i+eKQgHToaHhEyooVCWPYJG5Z0zebc3B3VXN/XzdkpUysmwswI/FdTqtwXT/zKsBcmLtzCL8y8DD3hqibcGgVvk/m75pr4K7EBVXFa/UbBc2GzZm5hEDfqA6Jwg9nq8yItLmqOyBXAcnXey3RrbEpnmq3PRTRgkyDPXAU2z5LGwZTKm7k9pN+1c1MX6wy6W+ohaw1hzr34igVfJSOsKf5WYLUHTpKua4s3FO9x1BP+0R99ds30rs2QGeA2h2TjylDr8DZXMkvTat9eYuawQQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795982513; bh=Fd8eOSJ4HegZBHsxr2u/9nb4dHdpuYKwuGLAc8PFhAf=; h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=eXKq/BKznr8Dom6miTiBno4HpRjSzsxBHTCBeJm2Uxz9expPd8rDFSzMtC5TpsrW+aatd07zkePn8AwQZGHAcZxjuUcC5Hc4FoYupaIGNRk7zKNJhiGUJX+Rtv+BnB1mR1vwcjJZ+jvBX4DmKOLwEFRSA5ebsXN9GNLZutXZ/M7Mg0p3RPE23PxBey3S0lVNoSjbzB1jWlOJfu2gxGitqja2y98UV6XgJP20klCqpcTEJQ9etakxWrVw+daK+bSfZ8p2JZZMEKBAMqEg6grmqrl0oXPA9nvhPuMpaVK7jIyaGVzqPPIy50BoMUBj7e69sAPb8UmyLVW+5fXh/5mUVA==
X-YMail-OSG: 83lUU8AVM1mVAc_gkq5TjwOEQLzZv3_fSF9vLCu8fBZdS3U5GjoZ.lXe8SkNzce
 E3wCQqrPFZzyBIAiEXB8jX3wZA82_Noz4C7uucsaPoz9.J6C68vwa6bTwbdj5R2hLr3VK9JPx_6N
 mBDV20fOqPm1z4eKXojEdQZGuy8WCLcNEcWEPeIpVHbijaMUncJ2jCdyoEf8Y1fpEQ2ONrt.bxpb
 7SOoq8xtv3lgDzqCoNlp7dZ2Zohz_vh0TF_7T2SVOGQUCV3OE0tZxf_wdu2O6mPA4zf2LNVX75La
 GZm5zadjCWIZ8MOmdENLxvtsZ69bFunFjL0GUUJJRVbQjlvoGivgTfv5XP286HKOkLJHmmokfw5d
 Dp_SwjqyxF4Sdn89fb3E4Jw8shXnaYBNHkn0vGxbtn8eSWgN8oNYL68UV_JVJvGwlsdcBUff6k5w
 8w6TgaNqliEW2mkXmUiFFUjxcPw.CeOeUMdiVY9xzPoNz1WLOl1BhVJnmnu84n_B4XYTzbSQYVlU
 FZh3CmL4k0Lfn1iEVdCS66ZUpdhWlQYp1TtaZf1dWCCybL.F5CweZnjYfN76c4IYSJK8ytR.cyhe
 CBXdT7tPxqtq5OPc5p8FRIUmgfPTvCkpHUG4XXqn36KmNXlvWaZSFnI6quJfUfvIKJObDhmCoZzT
 UmC3riInpVVTgiBY9eWbRhLT7Ljz2uE0Ma4HmIsw4lYbCqyVYPcHZM0dYGsdaPaBY1uA00rEmRMZ
 PwjkYmDd25jhrxNcTbxLIDO7QiRpPHEVtjeXap.ZC6fFNne3Bg_MUNioBo57dDegQK5GTH2LN8xX
 7EwPIjVnu3qk1qXU0VC3dbzgrcFwJ5lrIeMSMB39Jbi8fKhJgjBnUE1hB76GuRS0JmEs.x1pmAG.
 M5kJJ2KWrRaKTBoPJbiPTeACNTKs1x1nO1kGEhriRdaf3_J2F2MQy9MjCKAIRrM2RtQzZh9EY4dQ
 x.nJgeesm.1n827Ps_STkz8faMSd_okZxPpxQdPLu55x5jwt9HZSyJn5QLUkF8iZMXJ99W0oY76d
 HLaSrSFlZOVq_hL2d2H2PatWaHOZ52Y0KoBm8vLzhcgceeyPZwpr0b9pftDHvNRGe6k7dk.jmc_j
 EksqGAeAd992ZwBEtfPONIkaQTnDSmBJ_Vbh3Yptz26GY3cxyA75YDcIcePQVl9UJMev8JBWA5rL
 uHQ9Qil5PsyFx4DEUs4kmod7QJ5LGWORu2hR2BYMLkO6N66ncz.w5Vv5c0Hx2Ly6Zj67EGaRkbx1
 KOxDGbOfdcBjKgbZz1HEopvVcxX3OlA9_x73V0q5NvUJQvMkNXTblRXmL9Ny2oEOfoQPjNzNqPOP
 Fdb6nbhiJPbW_VtyWm77zuFZKqYsNJAZIyW2Zyplh8d3wqTtfhPJCGxkgo9YkweHVUrHBbdgBso_
 fd47fWImovN3SxuAlyWQvt_ruXVzKZ19ShHABsnorf_aPn8wXbu1eXvLFPn53Pbybc9M.M1r36eV
 EW0av36OgkBWO9vJT6A9PGSdJHO_jcbkR82hqc9J22TvOXJfOMvOmBRUqb2m26dOWBJ8uGKaGQ9a
 OMJ_nL20KQbBO4.5DovhLQaAvV9KDBAzSyAGQTXUgRfa0yWphUInLrH.puykq3kzAg8EyVOqL3Mw
 B.7MJ6dDwQTDxmWkVZcT1BY2fenMorCbuR7SI014s.IQtdZKS2cC0SYLxujKC5tnplX_i1ebI7wr
 aOl3so0krhdj5IavaYCw7vQ.hLLtcLR0vGF.OwIN0O5hFGQBWkHCgvsLNjCY4LR0aFiS.lBRYSyH
 sMra7Znr6JBePSk.79kn6jwojUcAoWKosbTe6MdJ7xHfDB7CwBLAZJV31lBZv39nMFbaQj_8tnnb
 As2l1GZvo2GhZ0xz5GsrihbDpRymPSArC6iW1L5c5Y_LEDAlJsTukkCeQjOOSPVFlNsASuaphgiK
 uNw6Rm3mkBUo4f92P2z4x.I8WAHLf7ySf2yPyift8UOrb081l1VzJwGuW.zbNQKORjKMwmiD0gcs
 6Kst1KFYZzq2xnC1u_2JjvXXsZ15Wqv7hULw8R8iLY2PhgbGsVQ--
X-Sonic-MF: <tomasz.unger@yahoo.pl>
X-Sonic-ID: 67ba017f-04e5-46fb-9211-bc17dda954ab
Received: from sonic.gate.mail.ne1.yahoo.com by mail-asdoutdeli-p-cin-euwe1-prod-sonicconsumer-svc-101 with HTTP; Sun, 29 Nov 2026 20:01:53 +0000
Received: from dip37.lsn.ir2.yahoo.com ([87.248.99.46])
          by hello (SMTP) with SMTP ID 0861a6a73c32b5205d423989d557642c;
          Sun, 29 Nov 2026 20:01:48 +0000 (UTC)
From: tomasz.unger@yahoo.pl
To: Vinod Koul <vkoul@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Tomasz Unger <tomasz.unger@yahoo.pl>,
	Frank Li <Frank.Li@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>,
	dmaengine@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] dmaengine: bcm2835-dma: Convert to managed resources
Date: Sun, 29 Nov 2026 21:01:45 +0100
Message-ID: <20261129-bcm2835-dma-of-dma-free-v3-2-cdb1c9a32b55@yahoo.pl>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129-bcm2835-dma-of-dma-free-v3-0-cdb1c9a32b55@yahoo.pl>
References: <20261129-bcm2835-dma-of-dma-free-v3-0-cdb1c9a32b55@yahoo.pl>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795982479; l=4990; i=tomasz.unger@yahoo.pl; s=20260311; h=from:subject:message-id; bh=fLOqGQPo8XN5x5b8EEF/ke+jSWdCui1cg9HsZ2O0KEY=; b=E7wLDR1isMALOj27sRQlHVNBmMofVAXJmTJJ4LgwfiS/cvi4N1ejS6EyovzqoduehqFKigsA/ rCE9fM/mpAzC+So0cTQaR1/4oPPAN+t54/g5/fYSCg9ROjD/O7ovVxU
X-Developer-Key: i=tomasz.unger@yahoo.pl; a=ed25519; pk=EPPsO91uz/0J2cTQ6ol+dgxYaieEc9dKSXWUb51n46c=
Content-Transfer-Encoding: 8bit

From: Tomasz Unger <tomasz.unger@yahoo.pl>

bcm2835_dma_probe() registers the OF DMA controller before the DMA
device, so a client can request a channel from a device that is not
registered yet.

Convert the driver to managed resources and register the OF controller
last, so that devres frees it first. This removes bcm2835_dma_remove()
and the error labels. Use dev_err_probe() for the error messages in
probe.

Suggested-by: Frank Li <Frank.Li@kernel.org>
Signed-off-by: Tomasz Unger <tomasz.unger@yahoo.pl>
---
 drivers/dma/bcm2835-dma.c | 80 +++++++++++++++++++++--------------------------
 1 file changed, 36 insertions(+), 44 deletions(-)

diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
index cf29d897450e..b3870c444a14 100644
--- a/drivers/dma/bcm2835-dma.c
+++ b/drivers/dma/bcm2835-dma.c
@@ -822,8 +822,9 @@ static int bcm2835_dma_chan_init(struct bcm2835_dmadev *d, int chan_id,
 	return 0;
 }
 
-static void bcm2835_dma_free(struct bcm2835_dmadev *od)
+static void bcm2835_dma_free(void *data)
 {
+	struct bcm2835_dmadev *od = data;
 	struct bcm2835_chan *c, *next;
 
 	list_for_each_entry_safe(c, next, &od->ddev.channels,
@@ -831,6 +832,11 @@ static void bcm2835_dma_free(struct bcm2835_dmadev *od)
 		list_del(&c->vc.chan.device_node);
 		tasklet_kill(&c->vc.task);
 	}
+}
+
+static void bcm2835_dma_unmap_zero_page(void *data)
+{
+	struct bcm2835_dmadev *od = data;
 
 	dma_unmap_page_attrs(od->ddev.dev, od->zero_page, PAGE_SIZE,
 			     DMA_TO_DEVICE, DMA_ATTR_SKIP_CPU_SYNC);
@@ -894,10 +900,9 @@ static int bcm2835_dma_probe(struct platform_device *pdev)
 		pdev->dev.dma_mask = &pdev->dev.coherent_dma_mask;
 
 	rc = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
-	if (rc) {
-		dev_err(&pdev->dev, "Unable to set DMA mask\n");
-		return rc;
-	}
+	if (rc)
+		return dev_err_probe(&pdev->dev, rc,
+				     "Unable to set DMA mask\n");
 
 	od = devm_kzalloc(&pdev->dev, sizeof(*od), GFP_KERNEL);
 	if (!od)
@@ -939,19 +944,21 @@ static int bcm2835_dma_probe(struct platform_device *pdev)
 	od->zero_page = dma_map_page_attrs(od->ddev.dev, ZERO_PAGE(0), 0,
 					   PAGE_SIZE, DMA_TO_DEVICE,
 					   DMA_ATTR_SKIP_CPU_SYNC);
-	if (dma_mapping_error(od->ddev.dev, od->zero_page)) {
-		dev_err(&pdev->dev, "Failed to map zero page\n");
-		return -ENOMEM;
-	}
+	if (dma_mapping_error(od->ddev.dev, od->zero_page))
+		return dev_err_probe(&pdev->dev, -ENOMEM,
+				     "Failed to map zero page\n");
+
+	rc = devm_add_action_or_reset(&pdev->dev, bcm2835_dma_unmap_zero_page,
+				      od);
+	if (rc)
+		return rc;
 
 	/* Request DMA channel mask from device tree */
 	if (of_property_read_u32(pdev->dev.of_node,
 			"brcm,dma-channel-mask",
-			&chans_available)) {
-		dev_err(&pdev->dev, "Failed to get channel mask\n");
-		rc = -EINVAL;
-		goto err_no_dma;
-	}
+			&chans_available))
+		return dev_err_probe(&pdev->dev, -EINVAL,
+				     "Failed to get channel mask\n");
 
 	/* get irqs for each channel that we support */
 	for (i = 0; i <= BCM2835_DMA_MAX_DMA_CHAN_SUPPORTED; i++) {
@@ -994,49 +1001,34 @@ static int bcm2835_dma_probe(struct platform_device *pdev)
 		/* initialize the channel */
 		rc = bcm2835_dma_chan_init(od, i, irq[i], irq_flags);
 		if (rc)
-			goto err_no_dma;
+			return rc;
 	}
 
 	dev_dbg(&pdev->dev, "Initialized %i DMA channels\n", i);
 
-	/* Device-tree DMA controller registration */
-	rc = of_dma_controller_register(pdev->dev.of_node,
-			bcm2835_dma_xlate, od);
-	if (rc) {
-		dev_err(&pdev->dev, "Failed to register DMA controller\n");
-		goto err_no_dma;
-	}
+	rc = devm_add_action_or_reset(&pdev->dev, bcm2835_dma_free, od);
+	if (rc)
+		return rc;
 
-	rc = dma_async_device_register(&od->ddev);
-	if (rc) {
-		dev_err(&pdev->dev,
-			"Failed to register slave DMA engine device: %d\n", rc);
-		goto err_of_dma;
-	}
+	rc = dmaenginem_async_device_register(&od->ddev);
+	if (rc)
+		return dev_err_probe(&pdev->dev, rc,
+				     "Failed to register slave DMA engine device\n");
+
+	/* Device-tree DMA controller registration */
+	rc = devm_of_dma_controller_register(&pdev->dev, pdev->dev.of_node,
+					     bcm2835_dma_xlate, od);
+	if (rc)
+		return dev_err_probe(&pdev->dev, rc,
+				     "Failed to register DMA controller\n");
 
 	dev_dbg(&pdev->dev, "Load BCM2835 DMA engine driver\n");
 
 	return 0;
-
-err_of_dma:
-	of_dma_controller_free(pdev->dev.of_node);
-err_no_dma:
-	bcm2835_dma_free(od);
-	return rc;
-}
-
-static void bcm2835_dma_remove(struct platform_device *pdev)
-{
-	struct bcm2835_dmadev *od = platform_get_drvdata(pdev);
-
-	of_dma_controller_free(pdev->dev.of_node);
-	dma_async_device_unregister(&od->ddev);
-	bcm2835_dma_free(od);
 }
 
 static struct platform_driver bcm2835_dma_driver = {
 	.probe	= bcm2835_dma_probe,
-	.remove = bcm2835_dma_remove,
 	.driver = {
 		.name = "bcm2835-dma",
 		.of_match_table = of_match_ptr(bcm2835_dma_of_match),

-- 
2.56.1

