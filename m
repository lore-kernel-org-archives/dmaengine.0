Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751654;
	b=YhE4B57Q61Pu8edY3C82TbgUuXUMr7ewvF3GKNM3M9TS4gDHuwLcD3fq+7nL/2A6SqXK
	 3+mNa0F+/InxOm9oO6V7dnIXgwObx3EDUPfTsXCsyIk5CJ6Cl6fxseP/1Yk5lqt/+Hytz
	 BLLggoPBCySbFcdqBPeKT3ai2bY6BfHSxFYHNIJNgyCsA8wYX1UA4nS5Wq8AUufXnuXmj
	 QIRMPyOl7qgtykj/rTtcJqHdNVdamQCG5aCsep/974/h+HWoXhkulbmp8NrZie/Zr9l+T
	 p81RZyzD8CqeW+5W7ji82jy+1mrFJmVtzJ4y+8f3LDcllRMAjBotTPqMvNq7wDWJFwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vaUXZXhJ2/oR81S1DBpoHyAoxq+8DQTxky6ZNrKwTVk=;
	b=FX/I5kCroGO0PZqnf4drrBfTEzzmIph2+H/0OzXL/aO/doGV8yhRQRhlkg6FRS1h66CQ
	 OEs8aarRTr1dAlnDuhcys8BpRM7Fevn4IgqW+K5D7Hv+dabbBDdo4wiGX0lxbJa3u3JVE
	 h3gtDM4Cn9ltD+hb8uZpxYYt71qvja8nlLMgzEXpkvnvWOAYSVcw592yGcFQaKv05FDct
	 ikq+JjrbaA+cAidYSz3x6tlnRSHcb+7RhEVUThP2E32b2gVJDvlv4NiPbGc8RYCcrHURc
	 XqNR2L1AJnTu8WeVLIIGD2d0giXOjjfwFI4fdlxcomY1dHtcR1Gd6tP13DktiW9bLkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fXNn8y/u";
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF60F606A6A2
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 17:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF60F606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fXNn8y/u
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f02ee04378so817885ad.1
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 09:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751653; x=1797356453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vaUXZXhJ2/oR81S1DBpoHyAoxq+8DQTxky6ZNrKwTVk=;
        b=fXNn8y/u/IWwlsSkLpEMWGvXgw0S+WQZxqC3cL9FxVlnIgHgTaaTDhgrJMZd2sVX+s
         8rtX+O3dYEqSaPENXFgzDdhkMUvWUg/0ZdfJY429mRbNsvqzQXcMyBkGYiGsJpfP2T+G
         g3/uHgagEjMdF9zRHt949Lvoe2vlC9hLO82w0hS4qK7QJgZA7HyNF2K5OtNoPX5tAU4H
         uhzDmN3oSEK18t/MpaA/3ZlkV/BLwQ9Hpma7VXAYuY2xVW1BFevlnZ/uGiXV9XkS+5Xm
         d2cgt2QrjFu1Ge8wSUOTQAwdXygQhCtbnCB/fy2Drn6HRCrLHn1kqTPpMvh3AbLju1KG
         95xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751653; x=1797356453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vaUXZXhJ2/oR81S1DBpoHyAoxq+8DQTxky6ZNrKwTVk=;
        b=I3fynzX8ZTOXnoAun1gF/ZfFeQxvwOwB+ttBgZMVYrbVbZt4g+SD/RECaA8o/4TKHJ
         tOlvFTQoiouPVLIR1wxBOCkV6iFXzEiRkdejkiiwmDQQZXB3ALF/v0Mv8doRrcfhlM45
         Ing4Fg7iVVqzRnNtSWwYwYsnogofL+quqHG+Y6qoz9Y+MQEa+ZI3W1s94h7Jr0GMlSle
         u87ok9g1FIqtL2bPZuqEaFw6g4eVJHnT8x6mjP6I7V30exWlJN0lbIE5SFxC1GOnsxdN
         vx3J47FDvHqgBCORPGta7yg/Qm34x14GwJqqCmnHrIbELS6Y3X0LP8iJ2CVJVYucSJqn
         T0qA==
X-Forwarded-Encrypted: i=1; AL+hErE5AL+VDWTqqdhln3ecutpoGOtLyUIWEfp7B2BkllZy7TvsJoZegEBN3ba4TP4Ovda3osPaAytFXPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXkaOiEaUCM1sakWRT0VNkCo6VY0uVE1Ut/nov4Uuehcs/7pnH
	6/g3zjT9zEoec9rUWxR8EPSjRY0V8RCuyJybwj9oCbIHtMOw/On5bvs=
X-Gm-Gg: AZFdTZcKRL2+U5R9t9SSXOVYjslg6cuFkDCKtwp/KtMzTo0o4M4C7eYAut/O6b9oJcG
	9XDyJEZsNXqVrTmsxP1BO5cSKdnp5wuemPxKA3iKnOeSIAvMV5DpQa9ZkNQD440KcCEIOj3/Rsz
	XhrMuMrqRXdrnzTDRQ45Cq8Yke+nOW4nrPCpV/Xd3ixwionyxAttOFAOIbF5toqe7p6yv4dBxC9
	YUWEBavdsDm7+6GhxtD+QR2Sd9NxH7uSnuq+/TMpb5dEj0GNGSa1Fe55Bv7NQMvxN9KufK5PaS6
	IZWeb+td5S8tPUna4UP1vQGydRCTHPeQOSrPs+aBlHEnGO6bY69sFyEDJHJjjt0+PFlhESD8f/Z
	Hn6AxEnApEMKHG/dSZOXJIfAYT9MOojD6fNqlG5adLrcrBQ+cexY1hImoZsBPMGLJYmBJDUTOnq
	QAhMFjkkwOKr8MYoK9W6EkWjgihjHtnolle+axnUeNDnhjPrPxYB5r6cT+d5RYyxTSpXSAokEcK
	b43Oys5xj6sSkWVqCu7vTCKdm0CjpjEscX4RqwMJ3dMBYbZJ+Ggub71h+oY9UXo7Vd+esmr4o+g
	D895sylcT8RcczlM5aa0HIkbrI6MzsdkpV077qT6H9PBbf9tJKBTiTQy4MGgANMtb9dO
X-Received: by 2002:a17:903:41c2:b0:2ed:3ca1:848d with SMTP id d9443c01a7336-2f1ba168915mr150176525ad.25.1796751653346;
        Tue, 08 Dec 2026 09:40:53 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79904d6sm70903155ad.76.2026.12.08.09.40.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 09:40:53 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Sean Wang <sean.wang@mediatek.com>,
	Vinod Koul <vkoul@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/3] dmaengine: mediatek: mtk-uart-apdma: Fix channel unregistration on remove
Date: Wed,  9 Dec 2026 01:40:45 +0800
Message-ID: <20261209.dma.179674684729.76181.9303558247913646915.1@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
References: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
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

mtk_uart_apdma_remove() calls mtk_uart_apdma_free(), which deletes every
channel from mtkd->ddev.channels, before dma_async_device_unregister(),
which finds the channels only by walking that list. The dma<N>chan<M>
channel devices are therefore never unregistered and their
chan_dev->chan pointers are never cleared. After root unbinds the driver
or removes the module, devres frees the channels while those devices
stay in sysfs, so any local user who reads their in_use, memcpy_count or
bytes_transferred attribute reads freed memory. The channel devices and
their per-CPU counters also leak, and a later bind that gets the same
dma_ida id fails with -EEXIST.

Unregister the DMA device before calling mtk_uart_apdma_free(), as the
probe error path already does, so that the core unregisters every
channel device while the channels are still on the list and still
allocated.

Static refcount analysis identified the problem. An LLM assisted with
code review and patch drafting.

Fixes: 9135408c3ace ("dmaengine: mediatek: Add MediaTek UART APDMA support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_ARCH_MEDIATEK=y CONFIG_SERIAL_8250_MT6577=y CONFIG_DMA_ENGINE=y CONFIG_DMA_OF=y CONFIG_MTK_UART_APDMA=m (object only, no new warnings).
Not runtime-tested.
Trigger: on MediaTek SoCs with the UART APDMA node (mt8183, mt8186, mt8192, mt8195 and others), root unbinds mtk-uart-apdma through sysfs or removes the module; after that any local user can read the stale dma<N>chan<M> attributes.
Allen's DMA bottom-half conversion also touches this driver. It changes
how bottom halves are stopped and leaves channel unregistration order
unchanged.
https://lore.kernel.org/r/89d317d0b1fbdcdc7e7b8683f607e59759f09ecb.1796741955.git.allen.lkml@gmail.com

Arina Kharlamova's UART APDMA patch fixes runtime PM accounting during
channel allocation. This patch changes driver removal.
https://lore.kernel.org/r/20261201-s2p-c03-v1-1-1db0d74a538c@mbzuai.ac.ae

 drivers/dma/mediatek/mtk-uart-apdma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/mediatek/mtk-uart-apdma.c b/drivers/dma/mediatek/mtk-uart-apdma.c
index bf242c4c262f..d1d3a3a20fc1 100644
--- a/drivers/dma/mediatek/mtk-uart-apdma.c
+++ b/drivers/dma/mediatek/mtk-uart-apdma.c
@@ -579,10 +579,10 @@ static void mtk_uart_apdma_remove(struct platform_device *pdev)
 
 	of_dma_controller_free(pdev->dev.of_node);
 
-	mtk_uart_apdma_free(mtkd);
-
 	dma_async_device_unregister(&mtkd->ddev);
 
+	mtk_uart_apdma_free(mtkd);
+
 	pm_runtime_disable(&pdev->dev);
 }
 
