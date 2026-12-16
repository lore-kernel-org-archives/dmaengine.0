Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380200;
	b=WUdMhNjaMFCq2yaAX73+/b6sY1Pcmj5H861yYYoe9lvXWN26ExA1zIyEGzPMKSyE8OVC
	 Ymyv7gd4A/5KLaXUWiPIATIbdf0xwkFWPTUaZjnbKbcbHveO7wjg9xOOp219fJgz5u3aM
	 kEV5xX+xCFy4zmXW0FOyL8Nzu9vxY/kW64bEItjYhjbeqfyFQzAlDGFFqt6bQmb0uP5zm
	 VqhKUxw3f7HcawO0QIO4spZwDryiz22zCQ0v5Djx4G2brGVgbfAR61hefUFXIC2zfJ37h
	 yaaJT3pa9iz+SvnFz0aTPTAxg9q7wFe2NmtwEFGZYrV5x5zVu4R8k9UN2AcUBj8sw8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380200;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OIsuMXTFCiiLv08nRdvrZMTZS/1A1Ad1VcTmaV5v6bc=;
	b=derlWLAn3lsAqCBnjji8ffooSsoAhFH/TK+VDYEIiQ5KG3Kok6MPFLETpWOFBYzUR50t
	 cp2m8kQFHuPxHK2C57AfulxXb0SfKkNGLJC6+yG52ZAEZUjmuW/i4OTr+9YiIksBLXA2u
	 bJVJ3gvvM6Px91c/xhCbHbFcTxOucit+RDLJlHce1weLA3DL1GnVi+qSfkiR+4EraiAeT
	 mqwz3zGSmQwdoEAalhXix/mf4XIQevUHTbL8KSQaO/I/BdlqobIRjaf2sMHHGQ79FTKB4
	 qeaKJKy21dpwbiWgc+Jb3Id4Ck0/3eiyuU+8NOkKRjJ0hys/6B7MZKSD5XWXSN3q9WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fy8S1txa;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="o/dbY5W7";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFD2606A322
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 00:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BFD2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fy8S1txa;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=o/dbY5W7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380199;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OIsuMXTFCiiLv08nRdvrZMTZS/1A1Ad1VcTmaV5v6bc=;
	b=fy8S1txaXhkiCKp67G8JVqlRfwh1leDmWviMbYq4trUoefg7LxQE4V6168Q6GoKypecZNM
	UO/aaPZAahmFoMUqkNckW8gcqa5PO3bAh0rsVk/M1MgZ7f+a3Bf16a/7F3wTC47x2RgNS8
	6h5DYUR+6Y5SoBmu7TgwVSXENvctBZE=
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-673-HfU2ZCTYPQGJ0YgZIWzPDQ-1; Wed, 16 Dec 2026 00:16:36 +0000
X-MC-Unique: HfU2ZCTYPQGJ0YgZIWzPDQ-1
X-Mimecast-MFC-AGG-ID: HfU2ZCTYPQGJ0YgZIWzPDQ_1797380195
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a486ff73aso2779661eec.0
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 16:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797380195; x=1797984995; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OIsuMXTFCiiLv08nRdvrZMTZS/1A1Ad1VcTmaV5v6bc=;
        b=o/dbY5W7Pltp9FCmRxCkBvqRolOwwOBsuaOkJQNoIJRQ0BL3K/Sf+E+ZsF3QBkfvMg
         /9A9V2SquR2q40Gboy1yilvetFq2i8XtI8R7FcDkxBC4VmdpsNj+6wyF0fJdNHJotKyW
         hV00LD2lz0mRFfKvMj2UIPqOj6TDV4yPH1/r7SRhvvqfx02QCrHKOkyRkA8ikjMUQy1M
         MHX0T5qpPOvZ6Pneryv1T5513hgaXoMff9Y2QVq22isEm5QZWzf3JZMy34Qp2CDDimxp
         Vx51fogMn2bVWVCl5mgRBQPH3nJg8Dgwcbx8LTs5bMp18X2hy1GQs4rP7u6duRsysYQk
         MVjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380195; x=1797984995;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OIsuMXTFCiiLv08nRdvrZMTZS/1A1Ad1VcTmaV5v6bc=;
        b=Qw2iHm9ZSehx2qIjmb6u0v0MjquO0qMfnD4mOGnktyR9LtGWAtPMCFAI8G9i9SyBHw
         Ju13lKoGMLHqGofXriIXmg6hQVMY1qrrM0d5GDPB95E1Yh15XJO8cQG9KCyjO+bEnA4N
         kQ3jvM7gfmL45kAlu+cZ2la0osRCeO9ZaqDVV047m6GGQCc9ujZoNND260TPSAxJRHDP
         SfVQWOpdRUOtEheute/YE3B2e+FswBUx1iHAYl7PBv0B65vU74KAJsAKvXufp3KE06Ao
         EL/HFo/2/XzTggMT/KMBty41W/YxNlgIHwrccAMrRT75bdczfXvBIsoWVQmULvnr7oKp
         GP8A==
X-Forwarded-Encrypted: i=1; AL+hErHfy7DDPSYm4DDQpIjGvuCYGa9tPn4NFDO0pItl/xPJA5CkZQAXLh0D+5FprsoCtJkrY7bg4Q95UC0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQEhfW55hpy7RhcDn6D0Xg9U9SRH27LxwlDEcgyBQCPoHtfO3J
	rhElYok+w6ShahaKrxw80MV+0IZQJV7u/gCtuva0U0ttIyjSPPRncipKSKbNOfZjbK/4+H0twKe
	vlcQxYwqZZrrEMFwroX+c4vkZs8Vu3DeCB+uSGZKMP4c+vlpO5YEltiFozqCcA4L3lRRJlQ==
X-Gm-Gg: AZFdTZem5Ev4fdcEqd0wANREAQlbzECL3MpCi5MlDi6mPt4Jfux3X2MXghJKvsrmI7z
	ipa9yezhp5JJ09PWeiapiVf4z1P8ogYwrxGpgedRpvLM2GHF2BRI8ubjZvMY91MaoDPL9fh5k3T
	xfP1gorNXA3GlOJVmQYDZbyGRV2pzN3evtXn+6a5Bc5itzyd5orIu61+Jn3tEYPFddmAKG1+0nV
	9tjzOmWL4riflrstmmJ8aRopB34BFGa+ud6DDGX14kEMYDXlwrAI3IMvSPO5W2L/U57wyXpWPoM
	r8c9efFS4eDZhsQdZRSIOblMjDgugoeMPAU9z64BdIhLHXsv7bVdLy4hK8NIgQHL1jmjNmEQ5br
	Xs0G0146bCzhWq7fsudW2wVLRk5Zg63fuWqOU/X1NhINovJDN8PMNrCETTBckm9q7oCruLMtuT9
	yiOWYcq20vDYHsLqTAnr6j3b50qVE=
X-Received: by 2002:a05:7300:148b:b0:386:ebc5:4747 with SMTP id 5a478bee46e88-38a5760571fmr467009eec.11.1797380194730;
        Tue, 15 Dec 2026 16:16:34 -0800 (PST)
X-Received: by 2002:a05:7300:148b:b0:386:ebc5:4747 with SMTP id 5a478bee46e88-38a5760571fmr466961eec.11.1797380194187;
        Tue, 15 Dec 2026 16:16:34 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb ([69.43.42.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm7884798eec.6.2026.12.15.16.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:16:33 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Tue, 15 Dec 2026 19:15:57 -0500
Subject: [PATCH v2 1/3] dmaengine: convert to subsys_platform_driver()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-dmaengine-subsys-v2-1-3b1313a6c2cd@redhat.com>
References: <20261215-dmaengine-subsys-v2-0-3b1313a6c2cd@redhat.com>
In-Reply-To: <20261215-dmaengine-subsys-v2-0-3b1313a6c2cd@redhat.com>
To: Ludovic Desroches <ludovic.desroches@microchip.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Paul Cercueil <paul@crapouillou.net>, Viresh Kumar <vireshk@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Linus Walleij <linusw@kernel.org>, 
 Zhang Wei <zw@zh-kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, 
 imx@lists.linux.dev, linux-actions@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
 Brian Masney <bmasney@redhat.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=8835; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=kkGHn/jid11r4yJ7PWwXqx7ZZDGYcAorNFHJCp5CYp0=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIVbwTNlL/q2yvj/fXcpDVzdSU3GjdNX/hOe2bWk/1bD
 u22Sn70q6OUhUGMi0FWTJFlSa5RQUTqKtt7dzRZYOawMoEMYeDiFICJiL5mZJiyz6VRPWIh4xQH
 hub3qy5UcGiceBnqopj3dUULCxOPbAHD/wJXuaVzkk78qb3fcpJV4Ryz8Hpn/hVmRet/m367cOy
 LET8A
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Reduce boilerplate code in these drivers and convert them over to use
the macro subsys_platform_driver().

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/dma/at_xdmac.c          | 12 +-----------
 drivers/dma/bestcomm/bestcomm.c | 18 +-----------------
 drivers/dma/dma-jz4780.c        | 12 +-----------
 drivers/dma/dw/platform.c       | 12 +-----------
 drivers/dma/fsl-edma-main.c     | 12 +-----------
 drivers/dma/mcf-edma-main.c     | 12 +-----------
 drivers/dma/moxart-dma.c        | 12 +-----------
 drivers/dma/owl-dma.c           | 12 +-----------
 drivers/dma/sa11x0-dma.c        | 12 +-----------
 drivers/dma/sf-pdma/sf-pdma.c   | 14 +-------------
 drivers/dma/ti/omap-dma.c       | 12 +-----------
 11 files changed, 11 insertions(+), 129 deletions(-)

diff --git a/drivers/dma/at_xdmac.c b/drivers/dma/at_xdmac.c
index ef0dfe9d37ba..2853b476cb5c 100644
--- a/drivers/dma/at_xdmac.c
+++ b/drivers/dma/at_xdmac.c
@@ -2486,17 +2486,7 @@ static struct platform_driver at_xdmac_driver = {
 	}
 };
 
-static int __init at_xdmac_init(void)
-{
-	return platform_driver_register(&at_xdmac_driver);
-}
-subsys_initcall(at_xdmac_init);
-
-static void __exit at_xdmac_exit(void)
-{
-	platform_driver_unregister(&at_xdmac_driver);
-}
-module_exit(at_xdmac_exit);
+subsys_platform_driver(at_xdmac_driver);
 
 MODULE_DESCRIPTION("Atmel Extended DMA Controller driver");
 MODULE_AUTHOR("Ludovic Desroches <ludovic.desroches@atmel.com>");
diff --git a/drivers/dma/bestcomm/bestcomm.c b/drivers/dma/bestcomm/bestcomm.c
index 310792ccd748..fc2e1575787e 100644
--- a/drivers/dma/bestcomm/bestcomm.c
+++ b/drivers/dma/bestcomm/bestcomm.c
@@ -462,23 +462,7 @@ static struct platform_driver mpc52xx_bcom_of_platform_driver = {
 /* Module                                                                   */
 /* ======================================================================== */
 
-static int __init
-mpc52xx_bcom_init(void)
-{
-	return platform_driver_register(&mpc52xx_bcom_of_platform_driver);
-}
-
-static void __exit
-mpc52xx_bcom_exit(void)
-{
-	platform_driver_unregister(&mpc52xx_bcom_of_platform_driver);
-}
-
-/* If we're not a module, we must make sure everything is setup before  */
-/* anyone tries to use us ... that's why we use subsys_initcall instead */
-/* of module_init. */
-subsys_initcall(mpc52xx_bcom_init);
-module_exit(mpc52xx_bcom_exit);
+subsys_platform_driver(mpc52xx_bcom_of_platform_driver);
 
 MODULE_DESCRIPTION("Freescale MPC52xx BestComm DMA");
 MODULE_AUTHOR("Sylvain Munaut <tnt@246tNt.com>");
diff --git a/drivers/dma/dma-jz4780.c b/drivers/dma/dma-jz4780.c
index e610aba09418..fd56f9f9cf48 100644
--- a/drivers/dma/dma-jz4780.c
+++ b/drivers/dma/dma-jz4780.c
@@ -1128,17 +1128,7 @@ static struct platform_driver jz4780_dma_driver = {
 	},
 };
 
-static int __init jz4780_dma_init(void)
-{
-	return platform_driver_register(&jz4780_dma_driver);
-}
-subsys_initcall(jz4780_dma_init);
-
-static void __exit jz4780_dma_exit(void)
-{
-	platform_driver_unregister(&jz4780_dma_driver);
-}
-module_exit(jz4780_dma_exit);
+subsys_platform_driver(jz4780_dma_driver);
 
 MODULE_AUTHOR("Alex Smith <alex@alex-smith.me.uk>");
 MODULE_DESCRIPTION("Ingenic JZ4780 DMA controller driver");
diff --git a/drivers/dma/dw/platform.c b/drivers/dma/dw/platform.c
index 7e76391475ac..02a70b38413c 100644
--- a/drivers/dma/dw/platform.c
+++ b/drivers/dma/dw/platform.c
@@ -195,17 +195,7 @@ static struct platform_driver dw_driver = {
 	},
 };
 
-static int __init dw_init(void)
-{
-	return platform_driver_register(&dw_driver);
-}
-subsys_initcall(dw_init);
-
-static void __exit dw_exit(void)
-{
-	platform_driver_unregister(&dw_driver);
-}
-module_exit(dw_exit);
+subsys_platform_driver(dw_driver);
 
 MODULE_LICENSE("GPL v2");
 MODULE_DESCRIPTION("Synopsys DesignWare DMA Controller platform driver");
diff --git a/drivers/dma/fsl-edma-main.c b/drivers/dma/fsl-edma-main.c
index da5139911488..ddf15474f35c 100644
--- a/drivers/dma/fsl-edma-main.c
+++ b/drivers/dma/fsl-edma-main.c
@@ -977,17 +977,7 @@ static struct platform_driver fsl_edma_driver = {
 	.remove		= fsl_edma_remove,
 };
 
-static int __init fsl_edma_init(void)
-{
-	return platform_driver_register(&fsl_edma_driver);
-}
-subsys_initcall(fsl_edma_init);
-
-static void __exit fsl_edma_exit(void)
-{
-	platform_driver_unregister(&fsl_edma_driver);
-}
-module_exit(fsl_edma_exit);
+subsys_platform_driver(fsl_edma_driver);
 
 MODULE_DESCRIPTION("Freescale eDMA engine driver");
 MODULE_LICENSE("GPL v2");
diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
index 77a73cf679e1..bd69405a2f53 100644
--- a/drivers/dma/mcf-edma-main.c
+++ b/drivers/dma/mcf-edma-main.c
@@ -281,17 +281,7 @@ bool mcf_edma_filter_fn(struct dma_chan *chan, void *param)
 }
 EXPORT_SYMBOL(mcf_edma_filter_fn);
 
-static int __init mcf_edma_init(void)
-{
-	return platform_driver_register(&mcf_edma_driver);
-}
-subsys_initcall(mcf_edma_init);
-
-static void __exit mcf_edma_exit(void)
-{
-	platform_driver_unregister(&mcf_edma_driver);
-}
-module_exit(mcf_edma_exit);
+subsys_platform_driver(mcf_edma_driver);
 
 MODULE_ALIAS("platform:mcf-edma");
 MODULE_DESCRIPTION("Freescale eDMA engine driver, ColdFire family");
diff --git a/drivers/dma/moxart-dma.c b/drivers/dma/moxart-dma.c
index 45233d59d358..091a803fd3d6 100644
--- a/drivers/dma/moxart-dma.c
+++ b/drivers/dma/moxart-dma.c
@@ -646,17 +646,7 @@ static struct platform_driver moxart_driver = {
 	},
 };
 
-static int moxart_init(void)
-{
-	return platform_driver_register(&moxart_driver);
-}
-subsys_initcall(moxart_init);
-
-static void __exit moxart_exit(void)
-{
-	platform_driver_unregister(&moxart_driver);
-}
-module_exit(moxart_exit);
+subsys_platform_driver(moxart_driver);
 
 MODULE_AUTHOR("Jonas Jensen <jonas.jensen@gmail.com>");
 MODULE_DESCRIPTION("MOXART DMA engine driver");
diff --git a/drivers/dma/owl-dma.c b/drivers/dma/owl-dma.c
index 31a6c6e01a75..b4b8e56eb412 100644
--- a/drivers/dma/owl-dma.c
+++ b/drivers/dma/owl-dma.c
@@ -1254,17 +1254,7 @@ static struct platform_driver owl_dma_driver = {
 	},
 };
 
-static int owl_dma_init(void)
-{
-	return platform_driver_register(&owl_dma_driver);
-}
-subsys_initcall(owl_dma_init);
-
-static void __exit owl_dma_exit(void)
-{
-	platform_driver_unregister(&owl_dma_driver);
-}
-module_exit(owl_dma_exit);
+subsys_platform_driver(owl_dma_driver);
 
 MODULE_AUTHOR("David Liu <liuwei@actions-semi.com>");
 MODULE_AUTHOR("Manivannan Sadhasivam <manivannan.sadhasivam@linaro.org>");
diff --git a/drivers/dma/sa11x0-dma.c b/drivers/dma/sa11x0-dma.c
index a6fa431530e3..70b191519053 100644
--- a/drivers/dma/sa11x0-dma.c
+++ b/drivers/dma/sa11x0-dma.c
@@ -1080,17 +1080,7 @@ static struct platform_driver sa11x0_dma_driver = {
 	.remove		= sa11x0_dma_remove,
 };
 
-static int __init sa11x0_dma_init(void)
-{
-	return platform_driver_register(&sa11x0_dma_driver);
-}
-subsys_initcall(sa11x0_dma_init);
-
-static void __exit sa11x0_dma_exit(void)
-{
-	platform_driver_unregister(&sa11x0_dma_driver);
-}
-module_exit(sa11x0_dma_exit);
+subsys_platform_driver(sa11x0_dma_driver);
 
 MODULE_AUTHOR("Russell King");
 MODULE_DESCRIPTION("SA-11x0 DMA driver");
diff --git a/drivers/dma/sf-pdma/sf-pdma.c b/drivers/dma/sf-pdma/sf-pdma.c
index 4770ec3470cb..c8e11ae6dcbb 100644
--- a/drivers/dma/sf-pdma/sf-pdma.c
+++ b/drivers/dma/sf-pdma/sf-pdma.c
@@ -638,19 +638,7 @@ static struct platform_driver sf_pdma_driver = {
 	},
 };
 
-static int __init sf_pdma_init(void)
-{
-	return platform_driver_register(&sf_pdma_driver);
-}
-
-static void __exit sf_pdma_exit(void)
-{
-	platform_driver_unregister(&sf_pdma_driver);
-}
-
-/* do early init */
-subsys_initcall(sf_pdma_init);
-module_exit(sf_pdma_exit);
+subsys_platform_driver(sf_pdma_driver);
 
 MODULE_LICENSE("GPL v2");
 MODULE_DESCRIPTION("SiFive Platform DMA driver");
diff --git a/drivers/dma/ti/omap-dma.c b/drivers/dma/ti/omap-dma.c
index 93b6a4682085..8861f9b41e85 100644
--- a/drivers/dma/ti/omap-dma.c
+++ b/drivers/dma/ti/omap-dma.c
@@ -1939,17 +1939,7 @@ static bool omap_dma_filter_fn(struct dma_chan *chan, void *param)
 	return false;
 }
 
-static int omap_dma_init(void)
-{
-	return platform_driver_register(&omap_dma_driver);
-}
-subsys_initcall(omap_dma_init);
-
-static void __exit omap_dma_exit(void)
-{
-	platform_driver_unregister(&omap_dma_driver);
-}
-module_exit(omap_dma_exit);
+subsys_platform_driver(omap_dma_driver);
 
 MODULE_AUTHOR("Russell King");
 MODULE_DESCRIPTION("Texas Instruments sDMA DMAengine support");

-- 
2.56.1

