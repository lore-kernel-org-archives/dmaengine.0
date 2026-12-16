Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398763;
	b=Rv0u5MvKBPISANRxNt2R94+3NuzJ4JQlrX7ukH13BiHAR2zdKB1uxq1INCAKRLm/j1Jb
	 CDBGa4kx/dFv2zzfMstL/DkatQXDchrmNHBweuYuI9lhi7SiZlNuNSt9SQR6w1dsI3DLt
	 6mY6GmAeCxzmMYNI9qj2VqJ65SRc4KScw3uN4qHevSKot2kdRIgp8Vp9HNc0QkF03+GTx
	 yQBN70/yJBUx5AYOoP1pWZZGYRmT9LeNRDwvxojOXEMQsvcYVZ4VgXUSxoGTFelxbMr73
	 s5HT+UoXvcTynVRLCl8qFiavHyUx1iQYAk/X+PhW16Lw4JNcxeEBMrNueDkkJx2S1EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Q3CHSMf5J1nMS4hq3C/Jc+VlcPRrCqrEJ9QnYDP0sak=;
	b=F/2SWhuBEkYv7eHqaMjd7ftWUuo669NMrTTh5KoNXpLD5Pzwc4QJlXESI9t4ugIeDVKD
	 fyUL9EoOrzOBCEoGHOP2MZ7OFXd5jk7/F7oLGhJX086fE8l/DWxHEw3LCpzpXZtXuODzy
	 7phcwbTNySEveZxL2e8Jg56oNrAqSWFCWbXQW6lHGivwLiLN6odck/NzsNWHxC000Bwlx
	 3k259os35daaSA+mpRDrYnLjh9tJbuU2DqGq/qLKpYZTABOu5yFUZ/PTe6lO93ZmhHS3S
	 R/5fywLC6N+TznMeq8IXR7Yugaiysawzc4t/rP1YB0Iq7Mi9kBaSUIhc/cjfu2q7O+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEJ5T8Vc;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A59060A260A
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 05:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A59060A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEJ5T8Vc
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-865799869e1so1064132a34.3
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 21:26:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398761; x=1798003561; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q3CHSMf5J1nMS4hq3C/Jc+VlcPRrCqrEJ9QnYDP0sak=;
        b=hEJ5T8VctyJxB2r2zCqwWyw+FLqkhJxicGtZItprvrY1DS3btNbvPN96E4TsoxVXhy
         T8Fxl5kTeyZIHBPYkA7YlNNwG3bcHXnoH6ebRHPzVOnshnuypw3WrRHDfAq/adH7VTlT
         hzhfx7Aeew4B6kvttzmZ2cyCoudMOFmo8IDa/pdejKbh6sKXMlkbccoBhns5K7QmEHvZ
         TkfTdru/MMvNZTbjgneU4yTlTp+kgoU5eWO7H+acHZhTYDX6mwSY60dVd6XadY2VKaFo
         bv4r16yVVyyO3JfwtQVVuRlSdUGbqF4IcS/uEmo2DSQtp6zWdKINF6VM+BQmPqMvx1uz
         Tb8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398761; x=1798003561;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q3CHSMf5J1nMS4hq3C/Jc+VlcPRrCqrEJ9QnYDP0sak=;
        b=dij6kwZhkZW7nAUAPFF52p1FJI3O+WEE/j3qdSKuGkT/kj2LyCHjoP6pGFcuckN5EM
         d3lKrM3DgBYyDVQV8xnRD1EReswMTpXaTtymEy3AQNJQgV7KRaFYOc8HOFqQbySQZHNn
         8jQjQVAD7XHKj6uovtcABaOJwy2XA6WZjWzvNoJ2ByzPLOe77RsqLMjxMxn7VE6yJwAN
         4GXldeH4tPdYtHGdASL9LPKLi2McMD48CoaG3QW/NADD0QpZNPFsBr733r072GJosFi2
         HGFaD/bdnugP2YxTpFKV3Pm/Mdvzc0l2eaZ9yEMZnR5n4qDRNdmEzf25yuko8F94anEH
         Ypng==
X-Forwarded-Encrypted: i=1; AL+hErHmHPMJ5b0Aeo2c3HZhhk2RL3ZacSOshVroQ2D5stn+PSixw0zwmQwc777o24CIwIxncK7zZ6IhuWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpBX7+v+TJehgjry00cI4IC25Ed9Y2qEQGfljBB3sjJ948R591
	BfRssU/wXxB76zFf3C1KFAtAVio5lPth1oe2FfstP71vKUmg54TJXaIL
X-Gm-Gg: AZFdTZd6tyvb7EOQF3eZo85+MwnbMizKGV9T3q+4IiOkM6ZSBJ2j4vN14IL9TqLCip+
	k+hOWuyRKn2dWdSkdGXbMN2iQhhcntm22JIPDy7i1Jx+RjDwKW28LhjVljud0vkfb4aYPtVGNC+
	icaQKbhjJo/vAFGzwVvi/cuYBbPja1LugBhp2XSjqI0XMKUbA1cnAqft+29dTIzw3NRpKDUxR+T
	IeISOePlSdzqg705vL7QBjqVpg4e80XFlW+TjhQX0yE/Apzx9v0v4hu9NusW6KteEtxOGN8cGdV
	ykkJsSu3YnnpNyqqRevicPgNu0Jxok1slkDjMwQPb8K0EecMGXJoSFb3e2TKiOVmESCejJZT1NJ
	nrEMkYK2aj0yPr1LwZYeeBxRYZ2f+DaDfVzLYDX//iKaA8MrZn8mhetdWMKk9H59NbF8a/xmjl+
	9osxVZcO6KXFAbdu1yBByg1eULU3xcr89dXR5JSVCieAKDlFITKUfxOVc43XqvJaeXKdF7W4/Pe
	FYUdFvh7dxYN86TlkjCzeUMWL7KWOobRE7z96jMO9cOEOcAWhfaQu0nxd2xM80CrCC2x9lHo5tb
	dy5Sr0MTo/lXsX3NHWjqPNiz3XL6heztDIk3P8NJohhAvrmTYCx/d9MSZoSC67bFPOQuvrYsujI
	z6ZlQzKySTMJ3rtvh2A0WPv3WykvbPN65YYuvKlJ0ijZVAzLvAKXYWO+5jiGEPQSRt/q8DKHwOJ
	/u/oiLWcJ2mf3laXpfzpm6V01mE8KYM+xXuiJa7iS7/AVa7sDFiJUip5UlrosD7H6Z5tYG5upG/
	zmB8Yrwi29W3ThJsd6UNdpo/Q==
X-Received: by 2002:a05:6830:3916:b0:864:4c58:7c97 with SMTP id 46e09a7af769-8661c7f34e2mr955947a34.0.1797398761335;
        Tue, 15 Dec 2026 21:26:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm4367738a34.12.2026.12.15.21.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:26:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:24:58 -0700
Subject: [PATCH v10 6/9] dmaengine: dw-axi-dmac: retain descriptors until
 callbacks drain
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
Message-Id: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-6-ee1f07a2d5fc@gmail.com>
References: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
In-Reply-To: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Sergey Khimich <serghox@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Baruch Siach <baruch@tkos.co.il>
Cc: Mitch Barnett <mitch@accuratesound.ca>, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>, 
 Wang YuWei <1973615295@qq.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

Termination frees every descriptor while a pending period callback can
still refer to one through vc->cyclic. An executing callback has already
cleared that pointer, but still receives a pointer to the descriptor's
tx_result and can use it after termination frees the descriptor.

An error interrupt can also move the cyclic descriptor to desc_completed
before termination. Looking only at the head of desc_issued therefore
does not cover every pending cyclic callback.

After stopping the channel, use the virt-dma helper to cancel the
pending cyclic callback and collect all engine-owned descriptors
directly on desc_terminated. No single active descriptor identifies
all possible callback references. The existing synchronize callback
drains the tasklet before reclaiming that list. Descriptors already
detached onto the tasklet's private completed list remain owned by
the tasklet. Repeated termination preserves the retired list, including
when called from a completion callback.

Descriptors that a client has prepared but not submitted remain available
for submission. Channel resource release still reclaims any left unused.

Fixes: 1deb96c0fa58 ("dmaegine: dw-axi-dmac: Support device_prep_dma_cyclic()")
Reported-by: Wang YuWei <1973615295@qq.com>
Link: https://lore.kernel.org/r/tencent_C00D995A9F70206DFD1330DCB1222EEBCB07@qq.com/
Reported-by: Mitch Barnett <mitch@accuratesound.ca>
Link: https://lore.kernel.org/r/YT6PR01MB63707769A78186335441B06879D87F2@YT6PR01MB637077.CANPRD01.PROD.OUTLOOK.COM/
Cc: Wang YuWei <1973615295@qq.com>
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 05db8b191bd7..3ea291e8a553 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -1202,7 +1202,6 @@ static int dma_chan_terminate_all(struct dma_chan *dchan)
 {
 	struct axi_dma_chan *chan = dchan_to_axi_dma_chan(dchan);
 	int ret;
-	LIST_HEAD(head);
 
 	scoped_guard(spinlock_irqsave, &chan->vc.lock) {
 		bool enabled;
@@ -1219,7 +1218,13 @@ static int dma_chan_terminate_all(struct dma_chan *dchan)
 		if (chan->direction == DMA_MEM_TO_DEV)
 			dw_axi_dma_set_byte_halfword(chan, false);
 
-		vchan_get_all_descriptors(&chan->vc, &head);
+		/*
+		 * A running cyclic callback can still reference a descriptor
+		 * moved to desc_completed on error. Defer freeing the whole
+		 * list until vchan_synchronize() drains callbacks.
+		 */
+		vchan_terminate_engine_owned_descriptors(&chan->vc, NULL,
+							&chan->vc.desc_terminated);
 
 		axi_chan_irq_clear(chan, DWAXIDMAC_IRQ_SUSPENDED);
 		chan->desc = NULL;
@@ -1234,8 +1239,6 @@ static int dma_chan_terminate_all(struct dma_chan *dchan)
 		return ret;
 	}
 
-	vchan_dma_desc_free_list(&chan->vc, &head);
-
 	dev_vdbg(dmaengine_chan_dev(dchan), "terminated: %s\n", axi_chan_name(chan));
 
 	return 0;

-- 
2.53.0

