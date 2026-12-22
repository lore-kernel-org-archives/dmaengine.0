Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946509;
	b=pOAshRUfEIRMEAXSQU70alAKtDzUvztTUMlavHQrQkLZFrwYDaQdpm0EUHi68ZvmgmQH
	 kMjXD+4b7x6pi+VM+VVOUANpKTErUtYhuO5PMFYEZPgL7ih2Z4CjQ04GjSRGPx8oJwFEL
	 ikGLZihsVs/B1RzL5kyhb1Jhjtk6MExc2FU6lGaVxddLeABzaa39wgzmBNDH+ppvpDc/1
	 mFWTW9E3j4IuFHfkDzlT1bHfzx6SkwATpOzlacqBiodbEAiJk5LJMqV0VAObzP52La/Vs
	 slvYHKkBMQ+KwA/LVUJKSZQ5ZEZ3SifQmeEduUnC1cHiVl7Ak8WKgfSy7giXUhZ0pJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MxmT5oNnKXaOaqRTqKwIoqC49TNiE5si+FogIk4fvj0=;
	b=V9T5tkHX6AmD/h5tRFp5Ruv5Qhmt4NxxNHegsubfMAAr4AsO0f0AoXJRGTb+SaxHbywa
	 xLjcCtimkIf8veDvTXA7iuLL7TI9pQp9yjNkMKInsjXZkT3UujQAolfiQ9shbguzq0iIo
	 z2Vctk6bQms22m+NOLGbDPwGd6VLelme2fA+cXXQxIwum9ZWIPqBLMWURQLmSRLCxzBHr
	 jWP30d9zwK3zYWArjYOXJc94ul61JcZJKdKN4g8T0rTZw74sRWo3/ZSO67MufvtC9zQpU
	 G4lisRI6lZuiIWMMh4Bg7m0Z01+P0kl+rqGr4hnbTJvMgXgobAMrz839ig/9d0MY3rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XtAnzgqb;
	arc=none smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2FB7606A685
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 13:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2FB7606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XtAnzgqb
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-99e0082c434so121069241.3
        for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 05:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797946508; x=1798551308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MxmT5oNnKXaOaqRTqKwIoqC49TNiE5si+FogIk4fvj0=;
        b=XtAnzgqbRnaKgfWhdYKvttE9tvBhggkRCVEYFBhV5BsErGICfKpXnryunMJUOLM6nm
         P+hEbu75q63NMkjTxKoNM2PSbFWT6KGNycllmQaWlAVMB+zAwD2n7lGn4FBIapnxRCyJ
         yJtf52vAleBsY2vFBEwCnqD6Y1KkLuUIVoX9slotAjKToMa7cOdd7q85YJxZSEl3HWi2
         nxuj7JbxLldsORrBv2XOwEHoReFsk7pn+9QO8XCo6hz9k8Eb3y00frgxWrH1+zucd5Qy
         xFTCO27ZmVh7zmf6+fCa+XXfYd0zEoNgKASIjCiY9uJW6Ji0XKFQ06kuKRkygz8S5cII
         4XxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797946508; x=1798551308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MxmT5oNnKXaOaqRTqKwIoqC49TNiE5si+FogIk4fvj0=;
        b=DZOPtZWqFxMNP+hKS1FG/Iol+1f/j//HioESEpmseAnxp0UG4C6bRuAAEWcNQeux3u
         rDEv7ioDW9SUi2QHWCl7daZygzllA6slZ5Ts8xxUSzopySv6kQ7A/SqWcgO/0NfEv3UF
         V3ybu+qwdCEDmoPsblFrPa4O1POyduouVhk+hIkSfygbsa4htj1I8Snorr53AI6kJ+Xi
         SB1BK56tzBK8wIHvfhg6k84nu6/ZWfaHEea/UnWpB5JSOTKESYqHpCOJVisY4Jgjm50k
         jmvHi2YGvWCF7UziSTuyDVBnuA3aD+Mrv/rcfOQjdXxUlvn1Q5X4k880xAw0PEgLiLPm
         XpBA==
X-Forwarded-Encrypted: i=1; AL+hErH+z1ZvlagoVsKYf+9L26+56azCLAAN/4Z2A65zZsGZJYERy+/eyhULAbmRclbwnNVbpsNQXaN7n1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjWf2fsA3Vl8LoNmSvh2V4vw2vnXDYNMRoZJuJnZFH9jgUgK/P
	T7CfA9mVcKDiJKG3A0KKFnL1Dk/c+8WS5XBbzK/AWHu1xq95x0rG+4ic
X-Gm-Gg: AZFdTZcCFU+bUnRSYxTyW4BEXu+oDG+O6sfppJ97UBtlXWkgXvxr3O6PN3BYLEq/zH0
	5Ocmc6zJrHeeAypLchCW5lI2jDgtGkbFcjmVE1IQceqQVep+1R2c/vNOrjIuJZfLBiKbHytiOp7
	HVnJka/OFC6KqfjPhIVSFUsQDVTrDp07e1EvTfMnejsHlwv7ezpNxl2QClAbY7VCGynXILLaMCb
	wKm4SY6wTvSCniEWGabufQvq1FBE/gvO5S+o+rujlrIIUH8nGiJVCai1fHOkj8m2EsADvHqF9YF
	2uAiSzLbjccLkTR+ZK/tcrD7vEXeK6YLV4ST9sbKLVukZozck0RIL5oOtho5hGriFewHO6u2Fsc
	NVV7ij4TSszxdolCJ4xS1xP3qiqrmoAnyF1Mr1yZlOoA5z4QenBgLuU8he7nHQUdCEQJtgKWlM/
	tEI4cUQsNdFkDtAMD/q070UZlf4X4y5yhl3x3kyEF5r7dOzxvA9ZWEFQ3RlDF2UCm0YRuShEOOj
	yKQYs4b1hz8MyWI86pTBEjxk5JF60tUkLiGtywZ6wm15K3vw00Zoe7qh8dTXvIjfzAxrVV3Lo3V
	oBKq2MVCIXTyoo9dTiLdEjV3sha3k20EB03Y7sUUV4lLfoGWShQYU+XvDkE866biUbngJJpYx5V
	mRQ3i4CsoDe3Ltgr1vT4cO2vMXIeTZav6RRG3O8X1CnpWrAEDVxaboVktVPKc4yk6O1XM7EdA+9
	n2Yh4PTHauIQGHI55qHwVL0A0=
X-Received: by 2002:a05:6102:6444:b0:79c:99ea:2c9a with SMTP id ada2fe7eead31-7ddbffe5806mr521180137.11.1797946507561;
        Tue, 22 Dec 2026 05:35:07 -0800 (PST)
Received: from kernel-test.us-east1-b.c.kerneles-bugger-518311.internal (218.176.24.34.bc.googleusercontent.com. [34.24.176.218])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908fb1b3sm3153205137.10.2026.12.22.05.35.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:35:07 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: kelvin.cao@microchip.com,
	logang@deltatee.com,
	vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	george.ge@microchip.com,
	Markus.Elfring@web.de,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v4] dmaengine: switchtec_dma: check ioremap() return value
Date: Tue, 22 Dec 2026 13:34:47 +0000
Message-ID: <20261222133447.3504-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CADy8qZi_9=oL2Su_dpmWan-=sYz137OhzS3XbWBhPRRRUdscGA@mail.gmail.com>
References: <CADy8qZi_9=oL2Su_dpmWan-=sYz137OhzS3XbWBhPRRRUdscGA@mail.gmail.com>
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

ioremap() can fail and return NULL. Accessing the device registers
without checking its return value may cause a kernel fault.

Return -ENOMEM on mapping failure and reuse the existing memory
cleanup path without attempting to unmap an invalid address.
Consolidate the -ENXIO error handling.

Fixes: 30eba9df76ad ("dmaengine: switchtec-dma: Implement hardware initialization and cleanup")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v4:
- Remove the blank line after ioremap().
- Consolidate the -ENXIO error handling.
- Keep the Fixes tag on a single line.

Compile-tested on x86-64, Linux v7.4-rc4, with W=1.
No runtime testing on Switchtec hardware.

 drivers/dma/switchtec_dma.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/switchtec_dma.c b/drivers/dma/switchtec_dma.c
index a386c3a28..31c11c176 100644
--- a/drivers/dma/switchtec_dma.c
+++ b/drivers/dma/switchtec_dma.c
@@ -1262,6 +1262,10 @@ static int switchtec_dma_create(struct pci_dev *pdev)
 
 	swdma_dev->bar = ioremap(pci_resource_start(pdev, 0),
 				 pci_resource_len(pdev, 0));
+	if (!swdma_dev->bar) {
+		rc = -ENOMEM;
+		goto err_free;
+	}
 
 	RCU_INIT_POINTER(swdma_dev->pdev, pdev);
 
@@ -1283,16 +1287,14 @@ static int switchtec_dma_create(struct pci_dev *pdev)
 	chan_cnt = readl(swdma_dev->bar + SWITCHTEC_REG_CHAN_CNT);
 	if (!chan_cnt) {
 		pci_err(pdev, "No channel configured.\n");
-		rc = -ENXIO;
-		goto err_exit;
+		goto err_enxio;
 	}
 
 	chan_cnt = switchtec_dma_chans_enumerate(swdma_dev, pdev, chan_cnt);
 	if (chan_cnt < 0) {
 		pci_err(pdev, "Failed to enumerate dma channels: %d\n",
 			chan_cnt);
-		rc = -ENXIO;
-		goto err_exit;
+		goto err_enxio;
 	}
 
 	swdma_dev->chan_cnt = chan_cnt;
@@ -1329,6 +1331,10 @@ static int switchtec_dma_create(struct pci_dev *pdev)
 
 	return 0;
 
+err_enxio:
+	rc = -ENXIO;
+	goto err_exit;
+
 err_chans_release_exit:
 	switchtec_dma_chans_disable(pdev, swdma_dev);
 	switchtec_dma_chans_release(pdev, swdma_dev);
@@ -1339,6 +1345,7 @@ static int switchtec_dma_create(struct pci_dev *pdev)
 		pci_free_irq(pdev, swdma_dev->chan_status_irq, swdma_dev);
 
 	iounmap(swdma_dev->bar);
+err_free:
 	kfree(swdma_dev);
 	return rc;
 }
-- 
2.43.0

