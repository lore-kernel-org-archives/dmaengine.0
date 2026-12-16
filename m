Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380205;
	b=NySfhhFdFJNyOleW5U6RnLsHak3/nLASjy2Tew7cRRUQc4kvFXsQL9y230g9w6fyz1Qo
	 qESEXB+vjNOBekyRNf3gu9BZMdlsSIv9rxtr7G9bPUQo/D3TRsSAQoTuVSE1gdITWLrw6
	 M1JQGMo1pqaoi3uQK9UkFExpzyxyQra/zMBgk0ucF+o8K2ljul4RFOQyS+toQCOrTStIE
	 aqmbXpwhUtD1tm2owZNfimfEPEr3UguCOLehgyhtM3eUeSmXZEVAyDYc4zWm5bEJEwRFr
	 G1fh40+LbvqlYWMKKK5mqupBy4d3inCPL30u3cltNt3df0l6tEomYIEgG2Qkhnr/V7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380205;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WyPBH39w6RN6jYOX4cg5sNV99GF9zvlSPyViJFleuJA=;
	b=xgOA7vjfFhTxnEEHSp4Vq7RAbIhHTvfDxFMN/oh5SdWX45sibSDpFeBL1iwcd3WqbsPB
	 /UTVrqfHb+IPXQePYzz6IMEMmkvz6yq8hjJu7MXFln96ruA2nPh9EhxxpLAlYq9J9ICul
	 qXtBiE2EH41fCcAexFXZrReJGu2w7yjFOktG72KEqdMtutzFWPW0G+oLuXMAFutzulgEn
	 Gc1AtcOTN8KC89fROLAQFAbnN9B9fyC3fULXh96B2uH6gjpPnAk6nmcwpLHysWCk4NCHQ
	 YfNI32i6zMJvPGoRQa/3+gkuSjEWGZ5v+KgW28HKKYGaPq/6pRtR9IcafVppPVS1mHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HTxLUwPn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DZ6E96OM;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 074A1606A31F
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 00:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 074A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HTxLUwPn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DZ6E96OM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380204;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WyPBH39w6RN6jYOX4cg5sNV99GF9zvlSPyViJFleuJA=;
	b=HTxLUwPnpeamLttBQ/13LbwoDkrIq1971Wu7dRaxKFlxeOnEb7intdQVPHrf5rbl3fabBK
	7M8BDz47zAbNNE78bMB4KuEwt4602LnYxKrSiXDRs4/+mSpXkrghsh1QZ/nrPnbXY+iNrs
	vd0+jyzeClM+uDDcnGbBaGvporNQlKc=
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-351-QiDd8G-_N--YfDiyiaiMaA-1; Wed, 16 Dec 2026 00:16:42 +0000
X-MC-Unique: QiDd8G-_N--YfDiyiaiMaA-1
X-Mimecast-MFC-AGG-ID: QiDd8G-_N--YfDiyiaiMaA_1797380201
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869accaac2so888227eec.1
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 16:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797380201; x=1797985001; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WyPBH39w6RN6jYOX4cg5sNV99GF9zvlSPyViJFleuJA=;
        b=DZ6E96OMzX5/bJ9Gn8cj7P05Dz9N20sgCOuVo7KE6qL2phvO/EU9Xbv6yysiZQM9x1
         bef1z4rsbmtQs5I73J0s/lLv9jhT+KI6LKjdKBNJ9U0a4DwT15OH4Esv2sssMFG4VDcQ
         h27i3SkH6duX8gea3DEf+Gre7iNHHHn42gidsg0XZ/LognBRMzJxqU/MSLyMFZcDCTiX
         9RVlrcGXt30BjHyArdpwKSHjcDEno7AYw+W8hEgYPWF0910ygj7sp/6c5oGrH6dBckGh
         kO3ft4g2San9MrfPGGTF5q1gXKZWaYbL34R8toUf0EzlQv7A+v3rWvWVyuPGMt34Kv0x
         GSPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380201; x=1797985001;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WyPBH39w6RN6jYOX4cg5sNV99GF9zvlSPyViJFleuJA=;
        b=fhnmOuzU6TTcTmnjirtP2MFM0Z9zQ29sysIcSiOGmq4+C2Adh0H2IKYm+duk7CCkxu
         JHqbVVBdIkFGfJteuIHG264TdVJnNR038YaELqT+vE9F0pxbf52dLVmS7bYjo1I/D6LP
         atfCxOJhglJpdhPjFHgLptkKIRwA2HzOW19GO3bJOXhlmTVeNMsqtqt/9+LwKPTABCn3
         uRee9lEpFJQaBNrfkSSG7cRALHejacb5Lo4Cg9OEv++KAHT+FidacFFGOKv6OGtekKLu
         80ClnjMBWnYF8I0coEWzAyyfgPnsWxieGX0s+ewV5wznIZIBsxOOBz1R1loYTQDVG6lL
         s3lA==
X-Forwarded-Encrypted: i=1; AL+hErGIMtPdLJ6Y3HCar2Q0+qedLRKpD3F9HetzkzJpEiPiUP3/RHedVfvCuVCtZHSPXjetcX5O5pEIc9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqAbTBfD59wyP/TU4sVXdjUouMA1eHyLnkzZ4gDXu1y/uoGM2z
	F2FkKCUYzu+gtXNnHGbZ0zW6MORrqDWdEmQPRKw5JnGtPR34T0Qdeqvc3mkkQpRLaKZIhLYn3t5
	UATn1jowFRr+qT3JCVV1L2+5aogML3SSVYlZtMJJprGeAvaRcxCghGfNLF69ipg==
X-Gm-Gg: AZFdTZcOc60VE7wT5XNXbHZxxRGHWANHEehz7NeInkNcpa4VOecDSkkAUd+kP9A6etR
	N4VNpI69tU9BOmLPrtc08Ehru3qs03DYnZtZ/M12vH6g+X/6qel2+GQ5PEwDlcQmWuwKPStLHXj
	LYF9YX683YFfPlpSWkpzoQOvhHusBYhJOQtUjemG9YW1l59tIcZo49eWQZbeCIRNmgP3odXhsRl
	Cehsl0Vr4VPdZ62FzrrIjpcza75W8If4MEA6yswn8T3wq2T8SHtRzqeqAjz7FWIOc2C/pYmtzF0
	XathaA9ak2vA7Vb6tIkPr5bi76Lhp2SGwWJOGd/gQKzExvxmwgt84ozHdSwI5ithiEuhNPTD4NZ
	dQIeVdbAyTVqeRT3cAnjacqk5EdCa0iVkp9BFt7yDxntX5LMx7xkcNzsV9b0ETzXO3UHcjxWtxS
	UzVx/OrBHfTBToNR+K4TFzAsaFUog=
X-Received: by 2002:a05:7301:1689:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38a578f5068mr448690eec.1.1797380201126;
        Tue, 15 Dec 2026 16:16:41 -0800 (PST)
X-Received: by 2002:a05:7301:1689:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38a578f5068mr448611eec.1.1797380200425;
        Tue, 15 Dec 2026 16:16:40 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb ([69.43.42.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm7884798eec.6.2026.12.15.16.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:16:39 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Tue, 15 Dec 2026 19:15:59 -0500
Subject: [PATCH v2 3/3] dmaengine: fsldma: convert to
 subsys_platform_driver()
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
Message-Id: <20261215-dmaengine-subsys-v2-3-3b1313a6c2cd@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1269; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=4Tmbu8lGeQaZL/DXr9wvzNR0+qaGHWPJMjK4TlBKq70=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIVb4QG5r66VrA5f96L1WGf/Z6sk9E6U//xR8Syp5Hfp
 2/gWFNW0lHKwiDGxSArpsiyJNeoICJ1le29O5osMHNYmUCGMHBxCsBELt1m+Gdr3rh2BVfQyl+Z
 JxtP/OW6G6+itnFD7H5jmfiSswVed7YwMsyze5x917hou7f5i7erNnU13fY/v3DS0WWhT3dMVfy
 b+JIRAA==
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Reduce boilerplate code in this driver and convert it over to use
the macro subsys_platform_driver().

Note that this driver previously displayed a log message during init
time, and this change drops that message.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/dma/fsldma.c | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/drivers/dma/fsldma.c b/drivers/dma/fsldma.c
index 99a878ed1444..fd3dca7616a8 100644
--- a/drivers/dma/fsldma.c
+++ b/drivers/dma/fsldma.c
@@ -1431,19 +1431,7 @@ static struct platform_driver fsldma_of_driver = {
 /* Module Init / Exit                                                         */
 /*----------------------------------------------------------------------------*/
 
-static __init int fsldma_init(void)
-{
-	pr_info("Freescale Elo series DMA driver\n");
-	return platform_driver_register(&fsldma_of_driver);
-}
-
-static void __exit fsldma_exit(void)
-{
-	platform_driver_unregister(&fsldma_of_driver);
-}
-
-subsys_initcall(fsldma_init);
-module_exit(fsldma_exit);
+subsys_platform_driver(fsldma_of_driver);
 
 MODULE_DESCRIPTION("Freescale Elo series DMA driver");
 MODULE_LICENSE("GPL");

-- 
2.56.1

