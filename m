Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343116;
	b=EhhBlifYKTjyYFJzHnQSdEnqjlsqrnnequIKGW2FS+hKKeZIJPkBiJZTU98X5piIwDYH
	 yig5VcYhtdUuih72Hd+teFhKe2bKd0djCH0jqQNT8BxLrC8NhqMJDf6M+YU9dYNoW5H9f
	 UwqRY+FqtaQI+k2UA77gKLoHc468KXp77hDrWynluQg5wZJenw/BGDZnVbM8+MMs4oKs4
	 IEl7Qjxi/rNHx7UWqSqOA8S9Bc8xNEsTB7RBtMoOwdBGRibH8XNhiV7xuNi5IdEKRO80V
	 ATJO5MAj+nBa5djIc6bS2rSxYjuvpqdecPufRB4+m32ht6mNzngWjFSs0vaviCWSlNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343116;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XHwQiXV/U+yV1mrrL9daXC2BkeXWHoDEM5zYHlQGEPM=;
	b=UwgQq5bi+9KrTVBprr4f386aI+CG2Sk3PNMc607zT9qVot++B17B3knkgW81sfaEfkPu
	 JBAULwTjpwWRghDIrE62fEiDaKgskdP6hBVDDgMmZaVvVrGHnJ5fD8SjHG3vKaWIJ1wf4
	 mYwe7/5plipdQJctswIDmq3JzQusbdXtF1AryeZ/zIJ+ezI3OG8pLoXW/VuRMtjPDfVZX
	 wX4I7yd6+XtX0FuMc92WeQMtvbKPZdbhFv4DXLDXjtxTDE/b1lpVXy05a8/Zi0cQKluQ6
	 yLgaxSD2blKbE5Xfl0D5Yb1YRv2SOqINfw2bA5SnRMsMCaOtjfg5LlUu8gPiH0eBijw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JuAJfuiQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE27E606A330;
	Fri,  4 Dec 2026 00:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JuAJfuiQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 177E21F000C2;
	Fri,  4 Dec 2026 00:11:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343116;
	bh=XHwQiXV/U+yV1mrrL9daXC2BkeXWHoDEM5zYHlQGEPM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JuAJfuiQiJFm7rbBu0rnypenCOq1DClOOOQTXNNTVs5BhNNghvDG3/LziyqDeOW14
	 lGwwnqb8EE36UWThB9ilGDSXQWVdKyIDlU1jPKjRBGIuJ2+1H5qydBD8O17NQh0BDe
	 jlH7G7kjp3uz5tW8+HS29Jp6+zKWiAlwp+GuGmFBQKO+MoI2qtLXujM+erRVC30AEA
	 l2zfbQe0Pcv5tGCN0SqfizPo9BzFdLwh6XqDwNS2gSIBHvPD8QyZPElCkKgN8Db55N
	 lNd9RjHrSAH6q4x+4BYA6OtpwGMEZGgo0JHWbWKrLGqp3F+m1Viq1XwbGzS1bjZaWh
	 p0WYZT3CBJI3g==
Date: Thu, 3 Dec 2026 18:11:50 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Maxime Ripard <mripard@kernel.org>, dmaengine@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	linux-kernel@vger.kernel.org, Dom Cobley <popcornmix@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Phil Elwell <phil@raspberrypi.com>, devicetree@vger.kernel.org,
	Saenz Julienne <nsaenz@kernel.org>,
	linux-arm-kernel@lists.infradead.org, Ray Jui <rjui@broadcom.com>,
	Vinod Koul <vkoul@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Frank Li <Frank.Li@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stefan Wahren <wahrenst@gmx.net>,
	linux-rpi-kernel@lists.infradead.org,
	Scott Branden <sbranden@broadcom.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>
Subject: Re: [PATCH v4 02/28] dt-bindings: dma: brcm,bcm2835-dma: Document
 the flags of the DREQ cell
Message-ID: <179634310975.1881530.1431613097411405813.robh@kernel.org>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-3-andrea.porta@suse.com>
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
In-Reply-To: <20261127122236.4976-3-andrea.porta@suse.com>


On Fri, 27 Nov 2026 13:21:52 +0100, Andrea della Porta wrote:
> The single specifier cell is not limited to the DREQ number: the upper
> bits carry per-channel flags (AXI priorities, wide accesses, burst and
> write-response handling), which the downstream Raspberry Pi device trees
> have been using for years and which the driver is going to support.
> 
> Document the meaning of those bits and add a header defining them, so
> that device trees do not need to open code them.
> 
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---
>  .../bindings/dma/brcm,bcm2835-dma.yaml        | 13 ++++++++-
>  include/dt-bindings/dma/brcm,bcm2835-dma.h    | 27 +++++++++++++++++++
>  2 files changed, 39 insertions(+), 1 deletion(-)
>  create mode 100644 include/dt-bindings/dma/brcm,bcm2835-dma.h
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

