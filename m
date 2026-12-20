Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769281;
	b=pkYmiVoVxZ49JCUd8FRVvq8B7OOlYFWPAuqb7k2aVtEkI0l6gXabyvqSQa7wNj5ky+Ka
	 iIPDrmKh5VVDnVGxUnX+ChUxOVtiD6oaljX5EL+8o+3PRHqMnOdm8VPPMrNN3hC4T0hfw
	 gFM3JuIW9oqidhzcrltzk+tpP+uypctEfFHM3MJ31lFvYW6t0nn9FhTK2cVqNWVvQWZTD
	 +NkWG/Fko7bvWoBm/ns3nhLrtoSmQYSn03G5nBCu+tCW+NKuPno5pq8aVOl+RqK+gqvnP
	 iH0zxZRQPIPA6Gv7cZRCI0Jkk9hZXUxqbUlrrkS+qXzgSqnKwErufzDm28V+5jvltLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8DFpTT0LUZQtq0Yp2U68ckK3PixVGc4q/VFDmJYVNAU=;
	b=qUjP9RsCAmPLrZk4z/E5AwUxn+tXJSYuspG23BP9ywjub2iwNneGdnAjD/mCsOCl5DXB
	 ktgbZnmB/FolgxmwfMUGd1VpmPlJsiptgg4D1B9uPY10sUrsbxslYui/NiTGRwVXOcpYo
	 lRYO1LkLF3pbR30xFdLm7woh/qS3MMU1pK/qHoA7JH1nRgPchI1V8ywJ6NUn9lPn+n36D
	 1y3/mlOf7Vk1/47sXWN8HFK1mvSaJX7jHRHgMIFQDZGnYkoR+nJVroWmayiG2Kl7YuBBI
	 x1rNxF2PY6g81d3dVo7h6ina0rHu9BtoEg7LhdnhgrLyULW0ubFe0cwuYt4kNEIDnHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrpZaRaC;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93DC606A325
	for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 12:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B93DC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrpZaRaC
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-996eeadfbeaso2130272241.3
        for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 04:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769280; x=1798374080; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8DFpTT0LUZQtq0Yp2U68ckK3PixVGc4q/VFDmJYVNAU=;
        b=jrpZaRaCpRrK7/ircMP8Iy2ichiRPsvcn/7T83qJWD4M14j5yHNOhVI6XdONuR8HWQ
         0Q4lrZadpFwgy2C+G13eDGERv+y3l0lwL/9/CEVh51JUv+p/Gzrcm2rjuAee/iVTALM/
         IkgwHEX7VglUHQZ5hA42FdCuRakomLiItjuosutHICUmjr7xGgZxknm2EULyn4qb+jYW
         KcG6IyjY9o/3QAb9ubkCccv8ijFhR6AXd+GBMLRuJmhjHaZNoYvjcMJS90MdwI02GPJ/
         4KLmen0XsyCXNcdbT2zGL1rE54S994U72zSiPSGkMSr5x+9+UTUor3eVw/ESAD9o6mpP
         DbXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769280; x=1798374080;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8DFpTT0LUZQtq0Yp2U68ckK3PixVGc4q/VFDmJYVNAU=;
        b=ioeMFK11X/OCXKZ8pOsTVUbiyf9rh3C+fDBODDq3yksCuV4kCV3+hXoPSpMZqQ8O/i
         r6Jlug9nXDv2dv7IaWVstshO/R+oPv4l5UPKOeF+lqeP01WGYyr27T6cR6mWTJ5f/0aC
         bNipYVzTxLLUi0Rn7pjN5hNxwSGPXxF6t4dg7R4zK0yf41JtNQa/zuamB2hs8025SGd2
         b23vv09Iz0v0PSYMNEtRjIpkjxXKCHv0Uv/6ltIzsj8MbinidA9gse03H4M7QY6aKz3o
         ESSp7YOG+TXFMfkZnxlRMZn1ZnFDx+0l+pmrHV7X3qJUUDePHgD/I/L0IT15vCtOMFPB
         j2zg==
X-Gm-Message-State: AB4q+uErK9o/KbTNkz2jqWTabEGu00F00AKc6lYnu47R+vd78H9X7nnS
	lGFipTTHxFTS3t96vx2XwMnyrkhEql1o08EXRe/mAY7p3Cidug5QDOmu
X-Gm-Gg: AZFdTZdlmWljRvUSIqIdIxBg/GPqg5jRS/lyuPAQ4O48EDio9GKG/nuKOwlFAO1jJw3
	7VNCIkdzOObBk0EpDM82XLJ2vv7Uhwy/bJ9kFDWNPiTdOwCXpAyuQKWZ4DJF+vd5nPmlGljPD4K
	nchL/fE6/5UOtKw6wtzq8zoB4Cm/Xl0NcB6/qQNcMsFug+qOkT2dg8J1swDH3sMSAPQ5e4NVnLJ
	lRqlzg+7Sg0ZyDSwUP8vbSaTppsjLkbMs4a0Ct1ZzaXTcAW8CaKoU/l1Amw/fDJV94UFi1yw6FA
	isxWEDtNPS7aVAUF3NirBkSURnkl49cxbUNFrpsxTBwT+VsdPFahjnDphkO89C7/z6xAMZLmUR7
	NPUizIMvduUVpUI62oWSfKGhg+JD6TwprWkekC7ajySt1nGhTOStfAZLHSqsLqExSl4M+fZW9/o
	Hev/fH3zyAns8mjBjc96+sqCzgiYSb4HF8Q5ZmNeTsdM0FkpP1nT09FrA3thMBdXPzw7NDY5ksg
	X9hwm1FIXapAeST1LR2PbnQEgkHpysbeohmAwFqMmCd9yhDLPIJgN68JUIHTRSoKc2O6x6AYHST
	fDyrU/oU380D0wxgjj8iDJ8TGlb0vl8MAJRYD0td5ZsHLxmtLVv1Tu+7ANwPwCHd9i1Yp9mvWln
	WXwC1gfz6/lezgLCdrFOLUxfA7V5GEDeKcZftyjETiGd7Z+vyBJIC0bm6Pvqh/50cqI1FSo3d8C
	p9v/EiZdSpByRgBVnEEdNVQA==
X-Received: by 2002:a05:6102:5805:b0:7dd:7f71:ac83 with SMTP id ada2fe7eead31-7dd9093088bmr1159543137.27.1797769279677;
        Sun, 20 Dec 2026 04:21:19 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9087b5d9sm1243108137.4.2026.12.20.04.21.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:21:19 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: kelvin.cao@microchip.com,
	logang@deltatee.com,
	vkoul@kernel.org
Cc: dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2] dmaengine: switchtec_dma: check ioremap() and put device on error
Date: Sun, 20 Dec 2026 12:21:06 +0000
Message-ID: <20261220122106.4009-1-davemadmaxxx@gmail.com>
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

Fixes: d9587042b50f ("dmaengine: switchtec-dma: Introduce Switchtec DMA engine skeleton")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v2:
- Add Fixes tag (suggested by Sashiko AI review).

Found by static analysis; compile-tested only.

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
