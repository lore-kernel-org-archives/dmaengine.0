Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733562;
	b=5eX0guEM1q7u8SuA+XuJPTwlqY9QAhjHFrpTa0HgsLUJyIhAQvugx+l2vkxBiD5BErgx
	 3gLBZVponXx59q8vFBNPD0XXRfmBuY0pyvywCs3O+W13jYpNr1I59xeUK4vi33brxqTO2
	 4JTIblaRe2f4eiCCHmDh2uXDnOQkoMZXUxz2dXAjFp9vRQJ6gwFLluxKl2i3qAOcBItSB
	 cIn/EeeZ5KDV9XJoAiGIpT4ZiOmHFIxkCzIPSpru7sjvpCWZ2ysH3E2d61xg30giAD3mt
	 zspwGS1L095kOGty6DHwfR23LDhtbcQ4S/8MRHdJlSQAUbLxgQ/g/t4ibrKtlfUfGxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
	b=z1RrcNiiCrt+Q6YzqMNMBhxeAA7EAtkNGnCwBOK9o4O4lIF/7IFZtYEg5nkEuZBhChuB
	 usmyC/6QoKz2uu6DbJ/VBELO+tXi6PSENYB5gNnWW4cem8mu2vwxkQMVIv3XFqshPQn9z
	 wa4yNIyvQjxZbHlcILwZ7OC55/SQK8a5VkWa+9bkWLMehPD87vsEHjYsLCaN7XydJTWSp
	 7WHAMvbqgF3SHxhkpHe+BMtqmstfA6I0XgtzcHluF+GbmiRLc73BdxlFDbYRCu67jt8Py
	 HFObk/S9mZI6Z92chfYbE7wx04GKrzEpeBctIIrbaOgFIpXmWANlVwsGMbIeRDm+X4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I1ENqXNr;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE2B606A68E
	for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 16:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EE2B606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I1ENqXNr
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-6df5e315bd1so9731703eaf.2
        for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 08:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733561; x=1799338361; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=I1ENqXNr94i5urozNQC9k7PoEnuXvUL/oX9CAjCw6jguQuEH0VRyG3GfhxKUUNVjjq
         R/1LqzeD4RgmhObE3gl4wEbneprbs2iyd55b7DbVtbqkFm1XEfJzsOh2E43I+bfOT/EM
         qWm+F1ftb4TKzwZhEuPLnzCp9vp0nWpzTZdF+tAZKLnDuMVgUH66u3ZmS+8O794d/MOz
         dNSL3+xsvMAQNXi9bMWUH/U+LyLL4de2/y9oPTIOEKMPyuHAPOgsFXMAXaFFd7125/lM
         MkT4iQ3vfMxvyHTquqSvYS5PB41C55onYWYw7dd57VgD6MIFCb+ZQiMzrBFlhMAocKxM
         oYJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733561; x=1799338361;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=e0djdeUzT15r7C2hZYj5cXt7V56M/hhdyoAxECBtrhs64fHzBvdnDLazCf9Vi/UL2c
         yKryifHHA+zix44KoUE6Y4fLIwbvBBt7Y02c7+3SJexkboZ9UiN6vdFEDr5K2TEBWrpu
         Ussw1dQ+GGK/SnltQOeEkmKsBGB6ZYWU+pZXY+JELkNvGkGUCPrtImj6GhWVViLQt6hn
         Vh4N/Ee5w2QNS3VV5YXzXRp7SsFDrgTHk06+Py7fmTd3Kcfd3tr73Ekw8EnxeaDt0x89
         AILFSv99x4ovCE8VfHgYcxa+S/nvywSjEjj9QsWnfLFPXFvTVKjMwPK0ujdbeuHL2qFE
         HcIQ==
X-Gm-Message-State: AB4q+uHMY33YvgUm1RyZ4Beryvr9IoBmcrO+WJmNv21Zgtcx1rbB87Gz
	/3wsPnFxxM5sXMFidQ/WYqeHdVDS670OYBn4uyWHgOP8cf0VuJ7b6aVA
X-Gm-Gg: AZFdTZeMpZijuFndowPl8cs+y6FPoLJnqSOnBy4iMAWJ5J5qLFL9BExbDNfXhSd5Ypr
	voTe0bHHbfJ5zchUbgoH29Y/KC4L+7oui3eyldd5TDHkjpIyqx9/ohehTTfw63LmfMCIbvTF3ja
	THbzT86NYOwdo/i14cYWbmMrl+UZYZNJkGgmRy01NLDTx937QgiMULic0nvHURssIbbN74r3GH2
	fsSDUfqc1tiqkZ24Cva4KPv/7QaXGHhvkFj91XDnN8NswBXLDyKJgs/a0o+TaOYEOgRSNFmJ6UC
	tpFrLNG8bWlotNSsyC4/6nTGh4GO7jNnIeC0SPvv2ayZ47GPAMAYIzkxE5toUSCbLcPRVApZREz
	Qnb+7LG4oVlL7ERHLFhJEaJFtfR8mAg6AMYdhXtNnl3LTsM5E/yqj8OwshzeAuo1x88/u+2PAU0
	NodVYU/tXut9oBcaNRIdnYpcESWNDDKXnYMAmia1KgyJj+VkymOFBI1OCpy/CKbnz2eHLyBXAPr
	MQ+vmx8wWPZWMhWyoA2Ow5mr0ANhS5+btF12Xh4OTcHbmODOePYkKo8Z06z7OO8toip979O7Fo9
	uHUtOV3x+bgKuELs6k2xOfT+NpQjd5/RW5Ahn5VR5QV8JiM/9NzQMqS2rz8duZUi19+6cNIJAjw
	jOvkx0s2eHLoHKOJZlIkFeTaUr55MqcGzBH6n4eImzwwxAIGl65vBSitH4sfmSlT+CyHJ9qU/jS
	n2yGTvyiBfVky0JG3HfPhq1td4UHxxiUJPzuwpGLXe7O35E9aeQKtve2lBeeLBE9Ns1ZKbdeHhe
	Vho
X-Received: by 2002:a05:6820:c83:b0:725:34f5:39bb with SMTP id 006d021491bc7-73ac695fcd0mr24853368eaf.55.1798733561331;
        Thu, 31 Dec 2026 08:12:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:31 -0700
Subject: [PATCH v7 2/8] dmaengine: sun4i: mark lockless accesses to the
 physical channel owner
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
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-2-3f2a538ef0fa@gmail.com>
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
In-Reply-To: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When a physical channel is released or reassigned, the interrupt
handler can read its owner concurrently with the update. Writers hold
the device lock, but the handler reads the pointer without that lock.
The compiler could reload a different pointer after the NULL check.

Use READ_ONCE() to take a single snapshot in the handler and pair it
with WRITE_ONCE() in the allocation and release paths. The snapshot
identifies a candidate owner; it does not pin the channel assignment.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index c877defeddfe..776b3951ea1c 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -322,7 +322,7 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 	spin_lock_irqsave(&priv->lock, flags);
 	for_each_clear_bit_from(i, priv->pchans_used, max) {
 		pchan = &pchans[i];
-		pchan->vchan = vchan;
+		WRITE_ONCE(pchan->vchan, vchan);
 		set_bit(i, priv->pchans_used);
 		break;
 	}
@@ -339,7 +339,7 @@ static void release_pchan(struct sun4i_dma_dev *priv,
 
 	spin_lock_irqsave(&priv->lock, flags);
 
-	pchan->vchan = NULL;
+	WRITE_ONCE(pchan->vchan, NULL);
 	clear_bit(nr, priv->pchans_used);
 
 	spin_unlock_irqrestore(&priv->lock, flags);
@@ -1128,7 +1128,7 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 
 	for_each_set_bit(bit, &pendirq, 32) {
 		pchan = &pchans[bit >> 1];
-		vchan = pchan->vchan;
+		vchan = READ_ONCE(pchan->vchan);
 		if (!vchan) /* a terminated channel may still interrupt */
 			continue;
 		contract = vchan->contract;

-- 
2.53.0

