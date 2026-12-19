Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721047;
	b=SZgug/725Q5mFzHyxk2FByNUAznqkoNqZedsZkdVEdRkiXefHjHDAhPvS9o+APEP+QpL
	 IcV8pfk9smlpc9QnQm+sbLAnQAnWwtTF7xtD6K8v6WdAGV3UFiIDfMnW7b6C0oJ+cMqNN
	 stSSrzY2obdX/vXP3WoOjVivH1zeEE8PVcPKd9oyZavnV0Pnd55xs/x5YLS7zlph60K9B
	 xcI+JJ8nWwqc2NIK4GUtjyTPzt53rzwotZoXg6r6rxhbMvOtT+c3hbHlkzLL1/0NFRI+F
	 lzWbEjpmQm+T+pXxQUex27jU+Pxe1VBjRQn0OpKTrCDL0/BdfuDgKhHt7RqYvA51vbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xlJRIrdIEsO3OQmmomVzRtkO3MubMC/BcjW1KMBdgV0=;
	b=JqQQ0Yg3iedrp2hmAnzF0TkDSbaD4V9SuxSw5bHu86O1WSlZe91/jg7smPf6wnZwmQpY
	 /dsoNalq2gDOx7n9Q+uOOfdy/aIcg6iUSEIA4BintTRKn6holv0DkFTU/Fw/fQRIrAwAz
	 T3gaYyXiwmMLQi1wCPBrG+qSXXT3pi5o7OT2Nv5xjNtnmXTED1zIuzhAyucqnjFEEDPuU
	 cJ+L6o8me5ZkbyJVkluqP+3eAQAer5EEYMTzOq0TZyWdFRrh2Vxl5+34wz1GitrE/s8VG
	 yYxlgjkdN/nqb2G9PMGit9y676/f3UE9M/tv/l7HSUM349rDGFI7W1r9QZxhYL/H1Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xsxcqa2m;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB057606A332
	for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 22:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB057606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xsxcqa2m
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f03b2e8479so987533e0c.3
        for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 14:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797721046; x=1798325846; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xlJRIrdIEsO3OQmmomVzRtkO3MubMC/BcjW1KMBdgV0=;
        b=xsxcqa2mrdhxmt8NcmDaIe/YrcJL00UOZkcp/CxXvYC15QlNqALiVjhLAdyBt/237i
         8OnUO7dLfvqYQaCdwlpxWQe1gWMamPf9iHjyfR9AEkH9TTYFVq0p12bvft+T8wMoXygc
         0Q7wsDvULQQzxNs/HAT7T5NE1tNPylKGPNcroD9iz40TUOAPT3QV5BRAD47UNSAVkkji
         5fZ2Mc0dHc7XldXn27ofYprNdO0NKFi7PSlK5ceRh21KJDSuSRkCnc5gxSJrmZ1NJayk
         5Jtrt7FOWE7kcglqGsX/DxxjyQhYDPtxYpri7Ps4sH/HcEPXiOQ54A+Hb+ZRsBsQNXL6
         Grtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797721046; x=1798325846;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xlJRIrdIEsO3OQmmomVzRtkO3MubMC/BcjW1KMBdgV0=;
        b=M+Sc3HfEtMvLR/31kc3JgMyzn107PmEavl5Dq4Ysg7ojVk2hmZkGlBEua4cBrLHIFm
         0TkdABL0QIt8TEVXIVIpE72sIJ9Clgdsr3mitQ1dRT9SE9Lq+axcx06SMEnXpzp1VQhM
         OSGMqvrp/BPu6y2FycNpTg7TDhy7Z3PfSJ2TszYUo6TvvFr//qjMjOCCNa8E+LjZUdXz
         bkl9jqpoAeKwF7SzqLCnIIU2KLZR9FO0krHmJKu6fhBtI3ibpF4cA8iS1cWnhs1eh7Ju
         oaahgKjojCx+DmWQjr2hSebYThtwt9qa/TAox8UK8Akjd0DyyjOoe//OtWc/D/6iTva0
         d99w==
X-Gm-Message-State: AB4q+uGoxGVXLDC2MqtIsRPKRAGR9u//khyI2FnoPyU0H7LWkp9+16CL
	5sWkaYkBACWJ4id9gtuHXflUkar1pdisUCxSWg7+gIxxCCeeC4hdsCiH
X-Gm-Gg: AZFdTZc7I40pwmlyZADDOxXXry8K00SUrt8QEN5QcfXmgsGtI1u7S4ChrohTW/cbQHX
	6+SrDXs9YtVFZzlQW47xyk58EYHg9gWYS0R9YoQ8qnRBJ1HQie8jF7WmTrCAkcDB8X+UhqYqIRT
	VUqYlqBtKx2RyHPz8KkDZ7AgroxYIzH4mYRw5BVRx1WmDv8uJJ+7gp7NgGK3lELTtkBeQoJl4Fk
	uB/lBH5Qd2K/AMHn/lvrMX66tFthjEvRiDhhdwoqsDYx/Gc/d8j2640vT4vJcUUdkNwkwwvdbyD
	0i6ufapHiHS5/fm2b1rPZ6EgrJDsVpYnANyQVjlQrdF0aCvl0k/FV+2zgmAcNBYUCViS55QARwi
	tOKHag08hJB6ofebGY115OvxzWDq6mVOjMcuujnmv3iQJCLb51bTjudp1icuF7JBbua2DcteWOX
	xToY8uOxmz7zc5jHHTBCAvTpKEKOprFCPTIZ8XN6g9fN+F+WAVMiVINaE6hnu5w0ewjt6d+V21W
	Rc7eq+Oi6zc5NAXDHIeCGGDfEhO9eWT1LJcMeUQA3DG+7HJYqc3WjC0ltbO1c/1UJs4LOuQY72w
	dRgTg4lqeWDzvVwXdsHzPmH4sZ+p/EiCKdwxu7RZbaa3ozs41xW35NsP6VzBiH2w7Npy7X+qd7S
	6cM6evQOUeZaUBBG48H1QRDscwqQSGGCqmDCvYpvVh3Ud5861OANgsF/U73jT9FOY08h48jTWmZ
	DIaQ==
X-Received: by 2002:a05:6102:54a8:b0:7cc:9f01:1378 with SMTP id ada2fe7eead31-7dd92ee61b2mr559302137.1.1797721045732;
        Sat, 19 Dec 2026 14:57:25 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359247423sm608139241.6.2026.12.19.14.57.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:57:25 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Kelvin Cao <kelvin.cao@microchip.com>,
	Logan Gunthorpe <logang@deltatee.com>,
	Vinod Koul <vkoul@kernel.org>
Cc: dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] dmaengine: switchtec_dma: check ioremap() and put device on error
Date: Sat, 19 Dec 2026 22:57:21 +0000
Message-ID: <20261219225721.31549-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Fix two error-handling bugs in switchtec_dma_create():

1. The return value of ioremap() for swdma_dev->bar is not checked for
   NULL before dereferencing it in readw(). Return -ENOMEM and free
   swdma_dev if ioremap() fails.
2. dma->dev takes a reference via get_device(&pdev->dev), which is
   normally dropped in switchtec_dma_release(). If
   dma_async_device_register() fails, switchtec_dma_release() is never
   called and err_chans_release_exit leaks the device reference. Call
   put_device(&pdev->dev) in the error path.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 drivers/dma/switchtec_dma.c | 5 +++++
 1 file changed, 5 insertions(+), 0 deletions(-)

diff --git a/drivers/dma/switchtec_dma.c b/drivers/dma/switchtec_dma.c
--- a/drivers/dma/switchtec_dma.c
+++ b/drivers/dma/switchtec_dma.c
@@ -1262,6 +1262,10 @@
 
 	swdma_dev->bar = ioremap(pci_resource_start(pdev, 0),
 				 pci_resource_len(pdev, 0));
+	if (!swdma_dev->bar) {
+		kfree(swdma_dev);
+		return -ENOMEM;
+	}
 
 	RCU_INIT_POINTER(swdma_dev->pdev, pdev);
 
@@ -1330,6 +1334,7 @@
 	return 0;
 
 err_chans_release_exit:
+	put_device(&pdev->dev);
 	switchtec_dma_chans_disable(pdev, swdma_dev);
 	switchtec_dma_chans_release(pdev, swdma_dev);
 	switchtec_dma_chans_free(swdma_dev);
-- 
2.43.0
