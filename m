Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491689;
	b=xjiBOlssbfo2IjwftugqTKmpKyJDqFJVi+7O/2Uk1iqtHFLhSXO1Va7Qyjw1NLxw4Z53
	 B/edzXN5lSaV3I//gCenB8Wrf2CZaUJ3H2XEJT/DtSY8xdVixJgfq0euEq/i+I/ElGn4k
	 r843feTzjThmIgxcigBoWXqbh7VX9yT8RRtVi2KlZ4VAqWZx3S2ACwDHQZmuKWrDEWlM1
	 JIYKHidaENz3+RAKoN3Lqjp0V2vX7rtH5v29b4unsDzsynyn5pwuzDx1qR5qIKJAPWIXt
	 CO9sCzk/2waS/CrvVjsbBGZcGQKcpgUgOBKpHDxMutGueSsRDsfPb7OqpPEbxTrHjUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
	b=hQ2qR0YuOYKmWGNIV6sM18tgpmtiWFWoXwNsLed2zqqPfDMcg06azMIxhf2I3DugzRGw
	 /TxeoXUnuTmKNeGDkMZCGh2RjhobzDmsL7Y+34JLNtpPq1P4uhoL9w8t8IXhvxCP7xsOJ
	 ML27viB6feh+1WM+m70Axh38o0csVAQf3pWdDn5Dohs30hnOa7WXa1gLUXs2BdONsA3MQ
	 eV+/ofgY7lFr9E5skey0bevB25uPe+75yqEPLKekM8Jq0KHCJm5z56SPtOaU+ZLoZXBgx
	 G843a/PV2crO3uavITw0EKyKEA0QTTmiK8QYN73a49NTedueuA/0VqKOVRalw0DwzDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZOZpSbZ;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5925C606A695
	for <dmaengine@vger.kernel.org>; Mon, 28 Dec 2026 21:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5925C606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZOZpSbZ
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-702fd86d674so6771535eaf.2
        for <dmaengine@vger.kernel.org>; Mon, 28 Dec 2026 13:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491688; x=1799096488; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=uZOZpSbZDOv3E0PZNpsVkDSKi6OmNr9gx+Qsu2btegGXDotkoGM/xsVJSHFaDlwtG2
         oC7xlfUS1x05HpnS/kn9bzE3jOJMbmg/ZKHF/Mzfuw3GerlcA8VgjiEM9xeVx1T+6FsN
         4rN86sDDPB5XmGZ3kVrif7rYSL6FpoUy88yARFcbwlLxiSWzThfWngdjBDUAPo0kWYPi
         Y22L1vwy5GAgUEl5xVFsNz1KgFj9gL7brPXRREI0s1cFpyR+4Arzu/xJ+sYjcpYBhdKu
         Jq1uGQAQLoZbziPaHgSAweMsmiJo42IKCd0g4Pf6DhQ2XuxCeyVblWc1VBvm1Wj+sj9p
         xi2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491688; x=1799096488;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsxw5quGOb2W+uk+MT+cqOqoQOAHQeMpBpeqD+K75tg=;
        b=bV8HGZNji9tRml7ALY9q2cEzXuh2wMbppnJhCSE+9p8cVm2vFsXEtVwFJwImVtCS7D
         he2cxBxtGiufFrsge190hIzUFOgCOxxtKFcy4J7O2w4gJ34C2iTBY0HLmp7H2IOkSt+P
         C5EUDuGjKhNeOdzCDQ1zfutplUZsz9fY8pZTLsynqOU2n/ESJtC7lLwBiVxGniN6UtHP
         hBpAPG5r82gheZpaSuwvE69X7LIFkX6pXIP7joC2E+zhoBdzqsp2Ua9sXyqa1hu5zhz7
         D43Sr9Pu6oxxz3m9nYltZJMfO/dtInZY0wkzvR01umS/zCKL8VvK3Ym5xjUS16N5qqAB
         IjlQ==
X-Gm-Message-State: AB4q+uHIMKfOsFWg2Yq22c4k5X+PlruoUZQj25Ul5WQFz4olntyeISJj
	tsgJjCxw09842BN+137lA89xaegYbt0AWqURRuFqnmwL2xZ2Bn0C+TWF
X-Gm-Gg: AZFdTZdQcHAVuj36j80WGiSAvdMFaB7iIxB9YqxdzvVC5xmMUkL3jUq7qnz3+qijTIF
	c6ZmsW2n0x8l0hLqDnWN0CzFOTGWno4VS1XfoihB/gB48w0qQhqPuPJ00VWxY7+4u+VUuHmFpnl
	cPFXeXO4J3/rT02hVF3658kcnQzXqGpksLjzSoHp/0NT/T02ogXx8wE+PTJKwThkN4NAGVgSJxg
	5OVOrkQGzrpMmVQu1rXLsx6gvPgDK62AIirzqZ8JqSc/oFCG74i434BfjKp6/JJ3t74J6NIzUbT
	+cgGuE6tQPhrG0BP/wpx+Hg1bT7KrE43cGR+Obiy1xj/itdB0b4iAcJOeN59OdMmMMgrGteVVIF
	vb7yqmff5uLcbCbPyVMHZjsx9FXC75U+qNEdE//Beis9GHc62ylcn7ryPnHD45rNgzOWD+DqH4E
	cHwfACLCk8652Dx9VruH8BmWseoxFHysUXXGPokSk1PnBkM/NC4S1qHQVLnyxXX8m6d/W1DDX8k
	YKmGB1iVtXFqFBJ6rg3dg4e+/GalWBNmOM5W6REm2VmIryM6+MS6J1r5/Y/TZtS5RpOKBozLIF7
	idM9HljTcHdSWNlAUGBEh4oQK1tjSoH2LhD6DhoCVv4fQ1NOWxK6dhHTGzkBn9nRc943jgaEhAn
	WF/O0ztjFj5R8yOs+guXKsQeIktSeMoJcIS7XVwDS7wjHzuo7yL2x6gwrXpthKQUPXbkAzpQuz3
	aKVDsf4zuh2ehZc/cEMT0RcZGbmGjoL9InZ91BYDOSqCXV64FQby/w9jPptqBLsn0J9aFNX4gtY
	6TP
X-Received: by 2002:a05:6820:1384:b0:71b:d111:221a with SMTP id 006d021491bc7-73ac6866f49mr16547232eaf.60.1798491688256;
        Mon, 28 Dec 2026 13:01:28 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:00:58 -0700
Subject: [PATCH v6 2/8] dmaengine: sun4i: mark lockless accesses to the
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
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-2-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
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

