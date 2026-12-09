Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818267;
	b=UPptl/23+WX3EaA8cisEtu1dpNHGDGF0ERrdX9ma0SO/hRl7lrckMfaKOl19XNOudWsR
	 eOGWwIzehvjWTeaFGB7+KWNwmqL9FerDgw1XYw6eVdUc91EsR7ed0wi2oHxthP7PLR+x5
	 S+Ue6DyHQIK5TpMQXFxFzNEYOkfzXm3wQWC/hblbJFnFiCqyOmXIdOA9cdgnuGo7YMuDC
	 JSlP5tdqruGSdTzDJRqVCul6d0GKpsWj76llzo6/lmhIDKtNC+ZAFE3HWH/0GRPxKn6wm
	 cC9GN5ySwSuJupkw4EsKBAdeHGlseq9QI41iXTNH/7pW4SCcbq13/hBjIyNHxgxQzIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FDYLF/RuqKQKQUm+5wonAyn2DqqnLs7xAhkGnW02He4=;
	b=1Z6ARdiV+dp+MH8uqyIroPeeLiAFpyFTJF0eU+wdTkYqzBtNCGQud3e7JNWpMv55pdUB
	 4OvkVHdpgb8oo29rC16oxDTMkfbk9+ONRDFezrvDGdeIgwVH5hX7enPkG/k2ZwGanrpiz
	 q34Z9QzYWjgd1J9QHe3qCWF7CUavj52Vf33KMaOpGrU4vyle1chmPke2jrp7B+EWvJhbl
	 9UY9LKBbcv8NB7dHF5qM+674N/Qc9sk2kzXbtKjxdDAyhJIpltY6K5bCwG9/RfjltGZ0Y
	 3ZpwhrsMKPPjmkSewvyx/a9A+uVc0H+CYBASXeOtES4lxi5yd0FVE6/X9yxQ8mPKJFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=g8Ii2tKl;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EEC9606A32F
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 12:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EEC9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=g8Ii2tKl
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1166523f8f.0
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 04:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796818266; x=1797423066; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FDYLF/RuqKQKQUm+5wonAyn2DqqnLs7xAhkGnW02He4=;
        b=g8Ii2tKlHrwl1vltfBbfwDM8aRWuI1a3k+XVMGOmXtRy1UdvRURAd8LlJw5q+MDdp3
         16kzrokPwwq+FhVrE01085Nr4+rfCxLS8lz5280fdY5IZXLUjbqlTmeCi0iOTABHZrQk
         Vc9vEHBX1Fe73HI2tQDXNoYqIaoKGmsfBrqxK6zfrHmZ/F7Hk7jMFQUbdH0uolMNusQ9
         hftLC1MQre5XzXMkfMIX0F2IOfJT9R09Yu2I7B2+ZHE7pgx2SpVbaRpWFqteKM+oxAiV
         1BudsceOHEf1QyQXoeZnOvm074Kgc+Ue/WCULfVke7do/ZRQIs/hG/xdle+5o2fdFTlY
         wZog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818266; x=1797423066;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FDYLF/RuqKQKQUm+5wonAyn2DqqnLs7xAhkGnW02He4=;
        b=bA/prjhhE9P8lrWOv+SsO2o/Nn7NB8LqfhfAcubICXXAHh9hFDjYA2zkuf8NqK6FjB
         xPLjSOO201WDCQfW179Dvf5/hbUPDpvzAA8RvOwO35qIcgRYqrE+1BaVMJIHolrw90a8
         6dcW22aOdnGyA4YZjxwS2uVMHU+6NGZGZjg2l55hf1LnOkOhtmnMHnioXJ5EhWWAAPGP
         DQgMCw5W2/tgYlGU7phy+g+T3DttfRWzQtccjNh60EV+29M4285zMw1EMIptFdQIFnti
         09YF9leTdnyAr9hwM+RgieFqFmfXA30srCGfneKXSWfWyfRURuRYQh9hWZHVZ7S9yLXQ
         siQA==
X-Forwarded-Encrypted: i=1; AL+hErFDSkJfQQb4pOkQGxtslpCfFcHHMT8+a4MnXVb9aLnWxWeJo9sQ9B+jnBiTmcupzZsQOjX9DWokaAc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrfGZ8rHhV0FzrsYmtQzL1wUPCjCS9ZZiV9YL4qg1ppSWGVewu
	+2+3JUTKRqmEwCGMbX4wL2Oe7sHh9pQxePgmrB0m1qldo4kvm0YASRhTQc31TyENdM4=
X-Gm-Gg: AZFdTZfL5DKMSr+NhtjrK/+MN399OBWiT0tlrNV5RdkaFDpTGseNCfu/L3pSH3wT++x
	MC8sBGuzWVrHhPslnIyOr0TkOD5iKQhYycUHXaVeWBd51oeP/jmk95dhVeMFVXWmFTx5vXQ1kPN
	KH5X9ky3l1gg/a1Mj3Hp70fRaKbvtHbiQ1DqWY4ynWdMc1pXT5QH4M1sjtb3+pCo+2fzUmEqOed
	AZvRNeGDeADVQa8cJyIicVT3j1XbnnJy7uiLCpjRnOSdwIVCjUxB1gzSgAwlB9xMK3HGxP7erq+
	ViOm/45En61KlWyDAGpMNCl2e79Nb/LrSpBoAdp3O/jTXyjfvPtuZbjZvse40xhvxtpZoTMDI71
	Ww5yX6bwZVlYSnhbM2C5Lvp8hLk37THaT988fDamSdUet3kgdGeP3NI+jhwoHQMf/Rmdz0CgWJ/
	8Ax2DZU8ApZ821qckHzI7yFXPd8q7Ntxo6W0PPFXPraUVbhUhrJnGOBuQcaU9MDxDsM+HY8WaKS
	2Z47KppRIDOmRZEeJwqn7qvUiIkEuVlaolh2X2Sn90aSINY6qYxG755QHKoucp3MVIZNEMyOVu/
	iLdMqcXJMwpompQ/kVfd/5xlb5Q=
X-Received: by 2002:a05:6000:40e1:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4dd8325a840mr12061301f8f.24.1796818265682;
        Wed, 09 Dec 2026 04:11:05 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e05c5fdeabsm5126988f8f.0.2026.12.09.04.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:11:05 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Wed, 9 Dec 2026 13:15:08 +0100
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Andrea della Porta <andrea.porta@suse.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 20/28] dmaengine: bcm2835: Support channel subsets in
 a controller instance
Message-ID: <axlGTCowjV_hYpHy@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-21-andrea.porta@suse.com>
 <fbb80edd-66d2-46d6-9819-b9a218c4f711@gmx.net>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fbb80edd-66d2-46d6-9819-b9a218c4f711@gmx.net>

Hi Stefan,

On 22:03 Mon 30 Nov     , Stefan Wahren wrote:
> Hi Andrea,
> 
> Am 27.11.26 um 13:22 schrieb Andrea della Porta:
> > On BCM2711 the last four channels of the DMA block use a different, 40-bit
> > programming model, and are going to be described by a separate DT node
> > whose reg property only covers those channels. The driver however
> > assumes that the register range always starts with channel 0.
> > 
> > Derive the index of the first channel from the physical address of the
> > register range, which is possible since the DMA block is 4 KiB aligned,
> > and only consider the channels covered by it. Channel numbers, and thus
> > the dma-channel-mask and interrupt-names properties, keep referring to
> > the whole DMA block.
> > 
> > Also describe in the platform data which channels of the block use its
> > programming model, and ignore the other ones: some device trees, e.g. the
> > downstream BCM2712 one, describe channels with different programming
> > models using the same compatible, and driving them with the wrong one
> > could corrupt memory.
> Is this a real issue with upstream BCM2712 DT including this series?

Upstream DT has currently no issue with this, that check has been
added to avoid memory corruption in case someone is trying to use
the downstream DT with upstream kernel, which could likely happen in
practice.

Many thanks,
Andrea

> 
> Best regards
