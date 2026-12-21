Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797886553;
	b=WHkdsRkwaX3xCnJOiphM2qCWxfb9q11FEbc+rxPlhGlupevmdW14GkblTGFbzMt1RqpJ
	 QucGIMPtfMYcTvd0Jx3RuvRzGYqmGFz7i1T5iiYjJWYFWy2WFvPVLYk2RZ6Ia1BrQYQEE
	 iryzKG6vBQh0pft+z62EbZNC4W7aGCEbrSV3jBHptUD1gJv+O5c/mhLkocuG7SqX3rgT7
	 4g2scOocbN/7Jt6nUidm3DurzNDZqTYt9W0b0n1p/j6ciGydw3ZffRXc6pP0nnnIRvEps
	 TIBkWxZOFCI7C0hnFtl/q+mnr0+A9lpkz8ztRpucUND9OPxSStSnq2h6Zq6EzjmPjZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=IJzvzL8Z8QoGMINh0xXWksxGT7IJJYCHcr7/itWiz30=;
	b=C4jQi5SDz7vZzbYFPkE7wWYi4J7WHAB5VCNJFcN3STUrYv4x3feQgHEcqqhJ8QgAi713
	 czLB9XXIYmQaw67AdQ7yVAX9bl5/UulJ3I0rKE3sFfCAa3zjSpFrZATf2knpJjHTbbiRS
	 Ekw6wz20+enlb8OuRz1mDC2lDzwkx+uWYjmlrJw6qK0zg04zaRCyady035RM0bGyU6bL5
	 Z3C7+TFPqWVyDJAkT//H2/iovfub6+BmZniovo1X0R6RveSp97Sn54UtTajMBWCbnD69C
	 kFwNbw3OK0zxWQXJark75Rbdk6JA1u2sl0Ozx+0lvk6hD/uz76QiuV1BAgC4uLVTSzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MA9Rb/Di";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2651B606A330
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 20:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2651B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MA9Rb/Di
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-681ed1a6cf0so266462d50.0
        for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 12:55:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797886552; cv=none;
        d=google.com; s=arc-20260327;
        b=ICt/ePmd1MbqsTTGl5bx7/OYYTsa4hzASUjRpwzPP1WkEAKzPzGHJWIZD4JqIUhHW7
         /79IdBCUUG60IYFwY+gTOnxZeH3jL0L/jKZlLlC14FEv36zlqNFXSA28egxSALCMdbkl
         Sm/yREAMPhwxRmChiSb5GQya6oqSkV1/TIhK2r2xL+XMMDW3TbErFP4yt2It2hj2y1Gh
         5FxtskibK1et5z9MMSnAC6HvhhDRM8TcHnWgzvTlwnoybowNky8CzcVrZ3urE34tPHR4
         CcrUG/GWmos8amObg+U2DKtbQTL5nuFD0QQ4we6l4uABHpuigKlSe4BQ5LKsy3m0nNFJ
         j84Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=IJzvzL8Z8QoGMINh0xXWksxGT7IJJYCHcr7/itWiz30=;
        fh=21c9TggA1e0ygH91zg8rV2xcvr2JDFhJQqXumsrQLJY=;
        b=mqmrK6KU4ZLeL2AVomQYGtm8n7gDS1N8KiTcuhAHRDMoTTqZ/NuPSZTxdnxYV2onME
         XiOD7qGYjq+HcIOzeTni8XSJKxU/aApTvUpUQcLed7oe85ER791ESRiHjetF1iZIyVjx
         ZO/ojwseau8d90NPeee862OMzJ9Le+bwovoNA5sifMjUkd/RGh0n3wH3qPGkpS7PGURf
         4kzg08PROlwFn6xyloFjzQbd+6pkXzMl4MLqoIapAO4GR+VNiAWYTE1kx/CnEQuNiXCG
         OQJaNkSXWBUkn5NuRB55UZGmIZSXUdSKsQL7/AmtVvjZejtkOlrRnpHGZ8x2yO1AbM64
         d1UQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797886552; x=1798491352; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IJzvzL8Z8QoGMINh0xXWksxGT7IJJYCHcr7/itWiz30=;
        b=MA9Rb/DiHwM0Po9nAIWRvJbRBANG2+sxzPIZoUlsWXL4sgMYBSzbgPC/eKdR5CzHRc
         Q57ShZ+aU7wpvVAAqyHcTrM7eynJxcX3bp7RjosrKxAHRQdsuqA22hsFfP/QBsE+l0RD
         YUbfWH9YaQj8J4FC+JCUGCFfhSqxDxISmtBVwtAGjRtO32LuipfVx8eErttMi3zVVA9Q
         46Jl61Haxsl5TAz4LUXseH1QqQZ1CTiJWQn3AbFM2gh47IJxibS660RCnF7abUhOglQ7
         lOOXxhPvpn47nvwx8zmjYi/AFcnUG9J+VN7JIvEsAWDv+38SunVjRI0bfHbTCxdNyNMf
         N6lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797886552; x=1798491352;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IJzvzL8Z8QoGMINh0xXWksxGT7IJJYCHcr7/itWiz30=;
        b=KlXtC5iFWOFcDWptqNxWxcaVYYSJ8SN9cZydjcaW3PWykiSpcBgBh750mGM8GT5Ppp
         YMZDK+Z9vVwvv3dZBoyi5iRy8K+IXUf52xPRBdsR17eudcPZcb3TU8fUb+zQ87DIPigd
         LjxpVhvf8l+Ngz9PohtqQ5fy1syKuPMBOewOQ0JoRHVivMzdZQcOV5cWCsfp6pDTZaT9
         MQlicG5vlter5ll9tAQN26nS0xGvpPSCQnkNbSZywYCUQ/hMtzTiH+8FGazLvGouQHBy
         LmkqLb9HiVAF/YR/+yg+SvYIWWnZJ1JORwvJaDTslMdKjmAGVUHHzQfvJhIA/0CJG5/R
         /jjw==
X-Forwarded-Encrypted: i=1; AL+hErHdHXzSbecITI8RGlWTZ3jHKD3nSeaU+D2R+fBS8ws6S+edm4VRMtvKy3GSuvG+O4n58///szXb234=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyh+6TOUhpAPRDWIbgDIoP6GBzBeaDg9/RKJQjuB4B8A0J+w3z
	WCt1rqrBheNfS8z6eIATl+lhb5V6xqeeS0D32faBBzoAV4CuGNZy2QGWWoczbsotuPNACIpe16l
	tRwahCUgYI0v3zr0O8niBm0392dM7/x8=
X-Gm-Gg: AZFdTZcjqswwUcQAwBRxMLKIx5DRT4Ok4sq5cu1yQ9kEDakg31L3MIkaL7qkkuSHD8V
	dTbr5FXNdWoqxEu3kVYLLj2DLHK52emcORYgMkMhJAc0QcTzDcMHpie+6PXEnpYgDXG1xRXqbpK
	0rNYKVKGGfhB30XBpYc8gcBBJnrbZ5V2qiIWundQSelhFF9lBMMjStNPdFCnfDzYspMmPtm6noC
	oC37VrT8SR5/+olRdsAyM+cRkBaD3KrDRoD6lBC54MUp/ZENMVCDv6DcuHN5HMjtFTmmQeiiksY
	NVvWE2nKud+WEHv7/I3g5oF9kJeGevEKmHjg0MuG1GNAItz1ycSqBeX5ArUR9gFNJ2FIccgZCTb
	MMR5B94tDNzsIbrgs930Q3XkImcOuYx9TW7D6L4WN7uIkGA2JuFRcurDH
X-Received: by 2002:a53:d013:0:b0:67c:11e0:564d with SMTP id
 956f58d0204a3-681da665b83mr1772893d50.14.1797886552135; Mon, 21 Dec 2026
 12:55:52 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: dave mad maxXx <davemadmaxxx@gmail.com>
Date: Mon, 21 Dec 2026 17:56:59 -0300
X-Gm-Features: Aa3M54piC3vdwzVk8qNIcNaPecoIw4Rk9-YaYxZIql7MSG4A063mAUqP0JtxmGs
Message-ID: <CADy8qZi_9=oL2Su_dpmWan-=sYz137OhzS3XbWBhPRRRUdscGA@mail.gmail.com>
Subject: [PATCH v3] dmaengine: switchtec_dma: check ioremap() return value
To: Kelvin Cao <kelvin.cao@microchip.com>, Logan Gunthorpe <logang@deltatee.com>, 
	Vinod Koul <vkoul@kernel.org>
Cc: Markus Elfring <Markus.Elfring@web.de>, dmaengine@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

ioremap() can fail and return NULL. Accessing the device registers
without checking its return value may cause a kernel fault.

Return -ENOMEM on mapping failure and reuse the existing memory
cleanup path without attempting to unmap an invalid address.

Fixes: 30eba9df76ad ("dmaengine: switchtec-dma: Implement hardware
initialization and cleanup")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v3:
- Reuse the existing kfree() path, as suggested by Markus Elfring.
- Drop the reference leak fix because it was submitted by Wentao Liang.
- Update the Fixes tag to identify the register access introduction.
- Acknowledge the earlier Sashiko report of the missing mapping check.

Compile-tested on x86-64, Linux v7.4-rc4.
No runtime testing on Switchtec hardware.

 drivers/dma/switchtec_dma.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/dma/switchtec_dma.c b/drivers/dma/switchtec_dma.c
index a386c3a28..8a4715fa8 100644
--- a/drivers/dma/switchtec_dma.c
+++ b/drivers/dma/switchtec_dma.c
@@ -1263,6 +1263,11 @@ static int switchtec_dma_create(struct pci_dev *pdev)
        swdma_dev->bar = ioremap(pci_resource_start(pdev, 0),
                                 pci_resource_len(pdev, 0));

+       if (!swdma_dev->bar) {
+               rc = -ENOMEM;
+               goto err_free;
+       }
+
        RCU_INIT_POINTER(swdma_dev->pdev, pdev);

        nr_vecs = pci_msix_vec_count(pdev);
@@ -1339,6 +1344,7 @@ static int switchtec_dma_create(struct pci_dev *pdev)
                pci_free_irq(pdev, swdma_dev->chan_status_irq, swdma_dev);

        iounmap(swdma_dev->bar);
+err_free:
        kfree(swdma_dev);
        return rc;
 }
--
2.43.0
