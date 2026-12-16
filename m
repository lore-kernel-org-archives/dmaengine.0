Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438548;
	b=ifGjvHd5diAfP1rwmwPSNR63KVdmdj+jDX7MoNlfFbW2g/NuiTrgokj6qc6ZAFDd4i0i
	 p7Gkvqid6353fmNUjnn9upk4SNNsKsSYLnj4y5GbZ9co7DJp/dVW1jo9zQVisafvWt/vm
	 CpmUl9/yir+n6V/XZMf/5y7H/m8KxbvoW3IMQRqd1n0NOQg2SrL//bNoqSFkOZu+cEtQq
	 ea0acCDHLvxOqfmrNmJy2wqwBb1WU4lLTxd7xITJecmWihVRTqqd/lIRyHojz1vXlf3gP
	 FcOHKOZlhlufkt7e5/Ts3THcSeSn90HlNMR/7v1h0L6+j9TyTjMd7XBjtUh6NYV369Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PxQmRKP3Lz7M8obp+tzsSTOqI+Hy3A4QaQJqggxnZnE=;
	b=eE1zbLB2DaVe964I+jOECqldRnLiBiqjXp+IeLCyjBELe3aH4Q1D9sR+f+zEunPOkRrT
	 k/KrGLKclEU+iRcVhUVQx6wL9hPbFkNEkJLujbBTF8oQDwVOwqOq1Wxf4PJn3luXG7GJZ
	 hK+6MxBkdCwwUtoYIIHcXfY0UvB8UThy8wREm9GxjsvY/SgVSV214h3w1l+9dgVduir+D
	 2k3gR0fJguILffcSJlSOkKqlpgO4E9ZIFT3GyyjDdQhnkCryVW0zV5OP4hcO5v8A9+/lX
	 UhwD9lUaxPa3WY3N0H3xHgDpuJPtk/2lnDQ8R19DbxF9nnuPKVyb5B4wih6LvyottkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Zn1E4F60;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C489606A322
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 16:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C489606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Zn1E4F60
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1724066f8f.1
        for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 08:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797438547; x=1798043347; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PxQmRKP3Lz7M8obp+tzsSTOqI+Hy3A4QaQJqggxnZnE=;
        b=Zn1E4F60illWn74tvF6s32N8md3WkSnFWUxaPprIQ3X9s3S+F/e3rFb/FIWlBGHtuR
         Ykmriui2sq3RhyrRlsNGAOX6R45H4O1bBSysWTjH3A738jA9WHnJFRji21WhpytxmtmZ
         FEufOfNOKbQi6SBDm0t1NHP39QjbtaaP85tnTh+5AzzOMJeVfowC8m6apbPoi/8oYOnh
         f5hs9e1cTmIQEj2jh6v1DIKkwLtpAq8yLf6P9nMFRVS4mF0EPcTBv5Dtn2L7Txdf6ozw
         ZDfC6rzU7WxuubjMSWNDcLdGHbPnKqUGgxbQqKsBkUA2WFM96eqP699+Dkr9Moj6tZvL
         k+LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438547; x=1798043347;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PxQmRKP3Lz7M8obp+tzsSTOqI+Hy3A4QaQJqggxnZnE=;
        b=TeXjJkvQrE+ICqTMqp1sOe8COh4SR5CRX1BTWhPiwjP3ryMILOKtirnZjh/JHAxSzo
         u4A0C8Y4mwgsJNqfAgbwCxgMOQ09rKqly168YFgBzismozWwn88HUj3HkHRadCY23mXA
         7e3GUCR52VzGBi5j+lMcVumzKNgUY3/YkP5ZzoixJ1r3hkZvsum5300xnXCu6+h6gB65
         YG+g011cRiXkGsf+V6Bn8pU8yzfrEAg1KVjO1bIMYnsHqwPoqOCzUmQBMfECxLbDIhPU
         hj8h0HOnZhFCxePqLjOzdqtOUKnsFVGP8Fc3gaWeli3c05tnP8A4GldAtfUw/JXOPn7j
         Qo6w==
X-Forwarded-Encrypted: i=1; AL+hErG/4DXsJEyN7OaQQbJ44HdxdMiuk50+kJRDBARWu8kC6kAf2/LN1IRWokVidlbKeDCFYqts+JxE6ng=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXT/WSJ2cumrO3Yc8fwrKGBg2IUHs9pfYZd76oupIUBfYemjOq
	/ZBQ+H0OBjI80rfzhxH9SWu0MoQNhnDJE2ZjY890vN5slVgUs91h89diOUyMWgN2fTY=
X-Gm-Gg: AZFdTZcHLlDbLjKNlONj9hT9EEcziQUTnhx0X5Dwu5Y0tOodHbeXdDkf0HJob10W0+P
	Fm9o019etCCII8+kyo2gbVWNpLfHN4PaXz8QcRqXoXEx8MN1aES6gt1hJ0LzaKANI6egHSBRBBc
	RPHGgGO1fWl5gs1/dWG/0jWxQW7r3+VKwW7Qt4pAkwUCvocRDq+Uv0Ri4+4p6SV2DoBDfMN9k+t
	4HwrrRmZx1FnZl3LuucIeGPiTkq76ZLrIeQV8252i321BR+4uo1aMc54/MAFsaE5na+CVN4CRB6
	ekywZArG0dizu1OJ47eTn2MBVtoS8D1qpqw8Iq06KBu5XEgUnYfkGvnN5NCXNXcwyKzuwPk4TMP
	LnJkI9dJggRgeBzTj/L1xCkhXP+N/kH9LI3U4luJDnTZ3Mt2si+LcrdKnaKcR8qX4iL8nSR8iTY
	JVyCSob7fIyfK28CyviLJ7+PvqgGAVYu/L+DgYvsnzqGzEVgXSQ0ngJn++hO3QXdUtJKr3YjZPe
	73uTaoWMBm38bZMGyt+C3zpjVCc6E0JbwG1lQ6PBiz8bQ7KnUxMqzTRugt0/97UPIpSojS5Kbn5
	o7e7msR/yxUBf3F8c9oGEkFGvE43MmzaMdJMkQ1/ITLrmWzUuQ==
X-Received: by 2002:adf:e00f:0:20b0:492:7efe:3fc4 with SMTP id ffacd0b85a97d-4ea7f94cffbmr4144511f8f.21.1797438546962;
        Wed, 16 Dec 2026 08:29:06 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccc00b5sm7191350f8f.59.2026.12.16.08.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:29:06 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Wed, 16 Dec 2026 17:33:12 +0100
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
Message-ID: <ayK9SNIlnMsjFjYm@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-21-andrea.porta@suse.com>
 <fbb80edd-66d2-46d6-9819-b9a218c4f711@gmx.net>
 <axlGTCowjV_hYpHy@apocalypse>
 <6547dce8-ab5c-4163-b54c-172f75da375c@gmx.net>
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
In-Reply-To: <6547dce8-ab5c-4163-b54c-172f75da375c@gmx.net>

Hi Stefan,

On 19:02 Fri 11 Dec     , Stefan Wahren wrote:
> Hi Andrea,
> 
> Am 09.12.26 um 13:15 schrieb Andrea della Porta:
> > Hi Stefan,
> > 
> > On 22:03 Mon 30 Nov     , Stefan Wahren wrote:
> > > Hi Andrea,
> > > 
> > > Am 27.11.26 um 13:22 schrieb Andrea della Porta:
> > > > On BCM2711 the last four channels of the DMA block use a different, 40-bit
> > > > programming model, and are going to be described by a separate DT node
> > > > whose reg property only covers those channels. The driver however
> > > > assumes that the register range always starts with channel 0.
> > > > 
> > > > Derive the index of the first channel from the physical address of the
> > > > register range, which is possible since the DMA block is 4 KiB aligned,
> > > > and only consider the channels covered by it. Channel numbers, and thus
> > > > the dma-channel-mask and interrupt-names properties, keep referring to
> > > > the whole DMA block.
> > > > 
> > > > Also describe in the platform data which channels of the block use its
> > > > programming model, and ignore the other ones: some device trees, e.g. the
> > > > downstream BCM2712 one, describe channels with different programming
> > > > models using the same compatible, and driving them with the wrong one
> > > > could corrupt memory.
> > > Is this a real issue with upstream BCM2712 DT including this series?
> > Upstream DT has currently no issue with this, that check has been
> > added to avoid memory corruption in case someone is trying to use
> > the downstream DT with upstream kernel, which could likely happen in
> > practice.
> during my time as BCM2835 maintainer, I didn't spend any effort in
> downstream DT compability. I understand the benefits, but this isn't
> something we want to support/maintain.

Understood. I will drop chan_mask and relative checks, then.

Many thanks,
Andrea

> 
> Best regards
> > 
> > Many thanks,
> > Andrea
> > 
> > > Best regards
> 
