Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380202;
	b=4Zbpfb6OOE4ve6HsIl4T6dVcSXiwR4BHuSyegUv7INzJg61IBs90YyhYsQMm9Alh+dVq
	 fJcYdtmkojUXxz2Xn+3fTwMSSO3NBrUTzH88PMH4BOAYNu7tGUkMJMqCLYryFA0bpzut6
	 oiApoRvhE5SDRZ/n6UJdp+YatSsNJp1MHpAZ3aIG68QjVgVOGB98WMgBBSChESi7m8Z5M
	 cJ1TPtr4KTTpvNfMHlXpHpob+Si4JfwYRjhMfps99mtfz0Bzxddieyt7yEAm1jzihWLSo
	 3qBj73xQyzhlE3lNx+9oHvBDvBaIYDmrrpHzMEapsC3hPaYdOdqKaUBYZqejtjpfDWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380202;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qgORKOu3stJUB5O9+Kr1DbJL/FKTbt23O6j7hO/gEa4=;
	b=tZuNVyklLgsIe+U7ITWZpo5vIKJnfvGcGbWlBmMVFlF7KHk4MdgqpUIWTOtTENE8h0Ov
	 qH3dd4qfJeteahCC/Qy9bnkEQuZZe+5P0lGyzDGZfYN39x0kUOa2lp68V0b7ZSNm9QA8x
	 hCacb0CmG7+JRsqB4ihYiIxffv75dNSlrIKGc1d8kUckdxuzmO0iVQxB3qcIsQLVeOb93
	 3ys7vOV6hbbJd6uSR9AI9ZujOLhjF+SgoI+0n5epFDu+SBeaGYqUYXuMILi7sYw9G8cEY
	 vBSGG0B/kwuIZ0XB9Zh98/AfNHGUGh6HGvQd+iBFfoiJqjsSHu9GYAvMphoZQZ6f7uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cj94UuES;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Oc8ALBkH;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15840606A327
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 00:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15840606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cj94UuES;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Oc8ALBkH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380201;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qgORKOu3stJUB5O9+Kr1DbJL/FKTbt23O6j7hO/gEa4=;
	b=cj94UuESpzIYXQtiNMWLmfMwEiSNQrtbss3XLdVbH8pw4Je5AkklBWHoKK3nSoiGNzBmii
	BQ+4ZYIZR7D//6FSSDXYc9+/pYKUBKAX0zjRLykSzIpwvydksdNWU9LXXV77Z2eLCwiqTB
	ovWsDH3cA973ynuuslG02J5WnVSaqsc=
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-344-uUAh7suBNNGPB41oibt30w-1; Wed, 16 Dec 2026 00:16:39 +0000
X-MC-Unique: uUAh7suBNNGPB41oibt30w-1
X-Mimecast-MFC-AGG-ID: uUAh7suBNNGPB41oibt30w_1797380198
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so1705592eec.0
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 16:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797380198; x=1797984998; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qgORKOu3stJUB5O9+Kr1DbJL/FKTbt23O6j7hO/gEa4=;
        b=Oc8ALBkH7/gX49INgJxCIe6g8OM9tyQeCik1ZqxwmTDXw6nwWIaA8LQUlUkItkgtMf
         FgD3R1t2I5EU21wkncJiuDBC0iFh3vV4Q/FUniK8uFipnhoIb79NA1aVVnaoOFWNQ9Q5
         F6OEhq1V1TKl53UOUHx7rOHuMa3wNX0wwpAsIBHMknaJiB3Pxki+tn1ouwH7r78/MxHN
         fB4G1HYVqKyGV4mctGr4ch+JF53IAVpxjhDr6lvzYrCovnVd7g1bMZIl63RaD295VCcb
         mboPx61c276/MYMaLNVnDkTbaJU99/xhrawi/wnIFwTkrrbDpCl5ftljjoDBnGMzqeTm
         44+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380198; x=1797984998;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgORKOu3stJUB5O9+Kr1DbJL/FKTbt23O6j7hO/gEa4=;
        b=gOkNvQEnZ7ZbTW7xORk+1xL0vUCzhjjVL1wPj/QQYu78hgx2FpmG5ITtrPcemUtzND
         Lc7HScXgFojh9QB6qtj7UV9fngKZLSGEqsHuwExYxGoihtSXpYT3Txkc3enqO6ybO8Ew
         zMVjPcz3xzX6MEXLmGMkmp9vLJmsCN+fVjvS7XtklA2oh6zQOtwpFObqm76VAN1S6yvM
         6iOJaCJ23RDkQhePIH+AwuEO/azuO57DysEa8KG6D2hDfLyQp9oaCmxERwdY73+dOzLt
         PPWyO8f9OV/Atovlr33GYOIG9w/f5ENPkg9YkapwTTDMlaYvobxvMwfMwcYcul4yUJV7
         i/yw==
X-Forwarded-Encrypted: i=1; AL+hErFI1EWK/iqXM+FsuWNGqmt2nr7Io9Dn2q0ddLiSDW/u0cYAd0tSHkJIzr/yl3rjLvcI/LgFQvU3cQ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKV+mQJudPChlJqzsBUv/OgtoxsKoycawnkmWEWY1TnzGtSl94
	ipBrJdwjL/c4DgaJdICaG2wbQI0VEkUg73VuhqDSn6P9VMNPU/KZSAz4SZ9fZX2l8Ttq2px/LbI
	SBJgr2pHt/MjrA63sIdhKWFvT3MrpufoWgNNtdE9USuP6UxrXR34AneLx11FB2g==
X-Gm-Gg: AZFdTZcsQy93UqFv+W7jEPYepM9AOk031Mo1HkFY9A9lpRbOTanf+RAnUQzrX6CKiXp
	xTaO/UiJ1Z/M80GBwR3fp2xDPzX0d3qKmNgoDQwmcEz8pvxJRmQs+Jg+11Gta5pPj/Sd+1n5dua
	6hjkJO5jjwOPhvFiRlc7cVF1LUnmkPZ2gQYMppomATWlAo1ONekPh7VBYRWx1eg/O73zwx3YjJU
	JaktzFYBbSiYI7Lt5RRdupkcdQ84HLZBGSiZsLpuDKPiPOi3vIRtKdIkZC6jL7Gk7RfGcr6+2L9
	JRfFdZZEd0NEFVZ2vS1xvS6bV+vgRacmCjvXl1EI+h9qfdBwleDjiqnU9/3pShtL2rhTN1l9KLt
	8yFkA2BwgEAUfp3vrx4P9abJZqT4aU4MgPlRgp8F6CJzjXItPb54o9gtfgvTlQu5xRa5KN1K7Wj
	t0rmq10EZ2HuBPOm0mnyx5AcSwDq4=
X-Received: by 2002:a05:7300:730e:b0:38a:45de:f6dc with SMTP id 5a478bee46e88-38a577b9953mr454209eec.22.1797380197882;
        Tue, 15 Dec 2026 16:16:37 -0800 (PST)
X-Received: by 2002:a05:7300:730e:b0:38a:45de:f6dc with SMTP id 5a478bee46e88-38a577b9953mr454156eec.22.1797380197253;
        Tue, 15 Dec 2026 16:16:37 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb ([69.43.42.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm7884798eec.6.2026.12.15.16.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:16:36 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Tue, 15 Dec 2026 19:15:58 -0500
Subject: [PATCH v2 2/3] dmaengine: convert to
 subsys_platform_driver_probe()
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
Message-Id: <20261215-dmaengine-subsys-v2-2-3b1313a6c2cd@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1446; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=glb1tefg6tnOrey05WgYD/KGe8MNed3/UOoj5APyEcw=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIVbwRPk/YrvNO0fANbaMPFsw9vvPjpPCnUZvW/tjdr5
 I8YXJJw6ihlYRDjYpAVU2RZkmtUEJG6yvbeHU0WmDmsTCBDGLg4BWAiG5kZ/ulum3//9f5ixfLF
 /Q01n96z3D/8ovPmmtCIV69M9uvt9Whj+F8ixjB3jm9y150ZUZ/F9iw2/eF/ueFgkN+j3K1mr3u
 THjMAAA==
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Reduce boilerplate code in these drivers and convert them over to use
the macro subsys_platform_driver_probe().

Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/dma/imx-dma.c   | 6 +-----
 drivers/dma/ste_dma40.c | 6 +-----
 2 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/imx-dma.c b/drivers/dma/imx-dma.c
index ca1d08e90a06..edec09a8b4d1 100644
--- a/drivers/dma/imx-dma.c
+++ b/drivers/dma/imx-dma.c
@@ -1238,11 +1238,7 @@ static struct platform_driver imxdma_driver = {
 	.remove		= imxdma_remove,
 };
 
-static int __init imxdma_module_init(void)
-{
-	return platform_driver_probe(&imxdma_driver, imxdma_probe);
-}
-subsys_initcall(imxdma_module_init);
+subsys_platform_driver_probe(imxdma_driver, imxdma_probe);
 
 MODULE_AUTHOR("Sascha Hauer, Pengutronix <s.hauer@pengutronix.de>");
 MODULE_DESCRIPTION("i.MX dma driver");
diff --git a/drivers/dma/ste_dma40.c b/drivers/dma/ste_dma40.c
index 531d1066f6d1..0991f910cfcd 100644
--- a/drivers/dma/ste_dma40.c
+++ b/drivers/dma/ste_dma40.c
@@ -3982,8 +3982,4 @@ static struct platform_driver d40_driver = {
 	},
 };
 
-static int __init stedma40_init(void)
-{
-	return platform_driver_probe(&d40_driver, d40_probe);
-}
-subsys_initcall(stedma40_init);
+subsys_platform_driver_probe(d40_driver, d40_probe);

-- 
2.56.1

