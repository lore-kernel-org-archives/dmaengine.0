Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343154;
	b=KNxOGHK8cewrA67QZeF/ioFppVImsN8+FEAhhrFgMKiuwz6lJM3AcRCAuv0+wtXxgBJW
	 MAOEbB7IWcdmSJKIO5ERFCn13MfCmwf22+XYuvbwjEUw0BDDy145C+NBU16nQof/fzioy
	 lPp5VdEK0R5BaKwOgnY6h6raYibitGD0uEjlVCayCSdkQgS1/xdfI7+Aq0AIKB4FgCefF
	 UhK4SovJlZ0BpJeZy83PmC5idW/5RfR1YWq6moIT3EFcd/7KYrXxTimxNCedi4UPtrPhm
	 OYuixW+2awXMsKwU+o359Ht7GfY6m4ZB7UczjmPaBvhHntuAq69BGtTG5WltKSWnFKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343154;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=70DIhahmYrixMPtw6VOesnLxh5Hy4yWpnfFN6SCGZ1I=;
	b=XozAEnZVe/tywfbSZyW6LscV9N3YYSt9rjjWie3CHom/o7M+o6urmyjOBnd1zbO+7j1E
	 hcRlurM6796XKIk3+97Azw6c5HuleBcDfneLgvVFFrt1wZ8RQ41SIYovnBOjNtoHuOhgg
	 pdbjSojd2brcSqkMxec3PXPf8lHiBvoW984InkXNP744ZQnDb7bJvkhYzsEjrFqn2nP0s
	 VI5LZMZaM/A3EwCuKr7IAoznjwZZTW/GawdPjnc0fKkranaBX1AYvY/6ePgsF5mpr3BZw
	 C9Cgd09ktY+/cXW23Jt36OJhrqXD95cKGomUfYQWfRNO/aCJji5bapKB1nCSlmxw26w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ABw48zUS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D936C606A322;
	Fri,  4 Dec 2026 00:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ABw48zUS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36C261F000CE;
	Fri,  4 Dec 2026 00:12:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343154;
	bh=70DIhahmYrixMPtw6VOesnLxh5Hy4yWpnfFN6SCGZ1I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ABw48zUSHTSDsFSrN1OgaZEW0Y2HLDBAPlZOGDckq6jP57N669PzMc7rAoMrea3Qr
	 bkp3w4bM/Q3SL/iZnORyF2CzM8Slz7vOauixfq92XRkkf2A27aHWr7lLv/vXNgGgd1
	 CFeY3K4OPm8BBFEXyndZXYxsmMWiGSknZZXHwi75q3D1qlNZPCeNrmqyPVurrnWea5
	 JQDgsbd2SXxJF0OaxjuESAYbuNCQFLV7GnbZmt7c8/LLRBt6ObkPb29OdX1weOL3Hk
	 A2BNQMvK2AoBgNtH42E1YwqngAaqJKhob1BaJJklLWT7kHSuUafb9NguZJuArak5rd
	 3tjW5YIr25/8A==
Date: Thu, 3 Dec 2026 18:12:32 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Maxime Ripard <mripard@kernel.org>, dmaengine@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>, Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>, Ray Jui <rjui@broadcom.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	devicetree@vger.kernel.org, Stefan Wahren <wahrenst@gmx.net>,
	linux-rpi-kernel@lists.infradead.org,
	Saenz Julienne <nsaenz@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>, linux-kernel@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Subject: Re: [PATCH v4 06/28] dt-bindings: dma: brcm,bcm2835-dma: Allow the
 generic dma-channel-mask
Message-ID: <179634315162.1888419.9687349120575223163.robh@kernel.org>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-7-andrea.porta@suse.com>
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
In-Reply-To: <20261127122236.4976-7-andrea.porta@suse.com>


On Fri, 27 Nov 2026 13:21:56 +0100, Andrea della Porta wrote:
> The available channels are currently described by the vendor specific
> brcm,dma-channel-mask property, while the generic dma-channel-mask
> property from dma-common.yaml carries exactly the same information.
> Allow the generic property and mark the vendor one as deprecated,
> requiring at least one of them, so that device trees can provide both
> for compatibility with older kernels.
> 
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---
>  .../devicetree/bindings/dma/brcm,bcm2835-dma.yaml  | 14 ++++++++++++--
>  1 file changed, 12 insertions(+), 2 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

