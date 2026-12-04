Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343295;
	b=3viwnDirvLl20VKjImTrxhKsc9ooT+fRaTNGppsXFUngcNbnxUaUraKEii61TjEx8NMD
	 K3S1WbGfhL133qOw1VZ2QcQ4/0zDhGCZPyhXStXLtqL17xPBHK/pFWKQVbqRf/9I8m7uw
	 bunVmr42yFhAQrSFWUD9grk/tqL5sJZQVjP/38IMQ62z/QiqnKVzGxH7XTZRF+X/yQ0ZZ
	 +7fLKeOnUlyXmT6GdcyPZInqNGaTWcnZNzK1Ot9jBwTGGFYl/73AO17JSST7h6T+EsNli
	 JDU7dclcw26QKkr9gYiuj8h5WoMCi4sCX21VvWmDeSnS5ZJgtSbA6F10vRqo8Boao2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343295;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=We/P3+pyJ7hEHTXG7rj1csLHRFaiMqCGUBVHvtQ6kbw=;
	b=SOQMAtjvl+xs7khrvfq6CmLFjSxw7e/kY2/wQdamW7Ce+mpIIqIh1lzZHBHpai5DZyRR
	 brQESYMHrCXQp2hqw0Xrs37uZ8gpBiKq/bLLyl8hKdFAmJE1LRXq0t+jTlHmNHtIhKG5w
	 ceSYroA+ix13e1XijX3n3cA/ThNuO+5L9eNfo82f0ORf2RsNu6ZnhjVDrJWKafHsIcLTT
	 z3GxMxYXe/+nbGYJ3ml3JXjTvLwEen5sRrQcgrn1Qfut0ocxzbK0RLzwnWZHUhryVZUf2
	 gB8AX47qwkos+qhCj+9tGa3GdK/y2tSKGOE6MzKs4whz7/xYR+dRVYfFqZ36mZ6vf/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4GTGaJx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59842606A322;
	Fri,  4 Dec 2026 00:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4GTGaJx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1DE51F000C2;
	Fri,  4 Dec 2026 00:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343295;
	bh=We/P3+pyJ7hEHTXG7rj1csLHRFaiMqCGUBVHvtQ6kbw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h4GTGaJxilvMI1JISB1yI5Q28qDBupGyGGWOg+ULc6o/eu28jO7clJsRI2I0qGZ9A
	 gELQCwLmGjG3awjK63QDMnzsFY5iERRH/fj0+ae0r68M52W3T/0ZEnLY1NJdXw26y+
	 Q/l29r4EeYR3MHofRd/pUl7i5R0lnyi5Q29dvaKufwOFnia6/Qs32xvYLCFKU1VuOB
	 jAvM/CDSJvRoUPB3l9jdZVjqT1RWSFvM+Ri+KhCLov2yPd/Fhy2vK3gaqkHpjG/dCW
	 hDWOLUDXzRPfbayX6apAb6rmaQFycb9YWMNOFWa9zCBSa1be+04oIKsB0F2T1/YYOR
	 Ku1SpHFc6mnqQ==
Date: Thu, 3 Dec 2026 18:14:52 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Phil Elwell <phil@raspberrypi.com>, dmaengine@vger.kernel.org,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Dom Cobley <popcornmix@gmail.com>, Stefan Wahren <wahrenst@gmx.net>,
	linux-arm-kernel@lists.infradead.org,
	Scott Branden <sbranden@broadcom.com>, Ray Jui <rjui@broadcom.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Maxime Ripard <mripard@kernel.org>,
	Saenz Julienne <nsaenz@kernel.org>
Subject: Re: [PATCH v4 21/28] dt-bindings: dma: brcm,bcm2835-dma: Add BCM2711
 40-bit DMA
Message-ID: <179634329146.1906126.9804544773992784867.robh@kernel.org>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-22-andrea.porta@suse.com>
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
In-Reply-To: <20261127122236.4976-22-andrea.porta@suse.com>


On Fri, 27 Nov 2026 13:22:11 +0100, Andrea della Porta wrote:
> On BCM2711 the last four channels of the DMA block (11 to 14) have a
> different programming model allowing them to address 40 bits, and are
> described by a separate node with their own compatible. Each of them
> has a dedicated interrupt.
> 
> Constrain the interrupt names, whose numbering refers to the whole DMA
> block also for nodes describing a subset of the channels, and require
> them for the new compatible.
> 
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---
>  .../bindings/dma/brcm,bcm2835-dma.yaml        | 47 ++++++++++++++++++-
>  1 file changed, 45 insertions(+), 2 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

