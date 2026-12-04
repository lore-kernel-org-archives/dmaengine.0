Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343351;
	b=AooKHkUpVFaNiBsSRgW3UfPzWAXBxxlbyM2TUPPZteR1QA8m6EzlGN0tafaKPu9oIttw
	 dFwlk3hmvmsB8Fv4EwsDAFl46z3CpCY/PC48Dvd1divkWLlvgvx9Nj/SlMZpQEtEW8sZ0
	 bsTH+8KUELTEsuV4sk8PXxufz1RtMCnSvP4uuxxksiJoviLbHozUCQBkHqv28eivkxA5L
	 okiecL522oiwwoAOOPJdX+4p//zB/LerxA/GGeqgHWfkGmJ9dK/mw73TVt7n0MM9JORs9
	 3ZCUzhMEwKB1QViEE9FFyGtMHcgA3aCOxAJJydAOK7G8+UhqDrD/shnwQ4rPzSw5EqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343351;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5z6KznWpyhqmPsgVyvMAStGSvo7JHpZ3UYLUKPgCygA=;
	b=vvuasnbeegUY1/BHYwIB3W07AvX7ON7DX/SuH72ETchgh2RR/VE8E/7qiWess9aR3pnL
	 VgKh632vwv4TkJveyC0dEpO4f88z2YGDHMzb8ihKqqIwkb89JiqPAapo4nu3q68TgFxkS
	 6C4Tpr4oSo/t4vUPAmZqR0vsZ76J/zMzbGb0oi7UujLB4+U8YmT4A8+7b0PxLp6lkPzL6
	 NK3+iv8mx5KziQZHRa809eDna32i8A3sZI34fCvUitBpn1Z9DvD6WI69q05b6shoPXXJV
	 R8wkEtOfvu6LuJKG5GoThkk1UUlDRmJsIJ94myWjWK5+IUfdUygWFrpxaL51WKxjiIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZIK4NmTF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38DFD606A322;
	Fri,  4 Dec 2026 00:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZIK4NmTF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BDC71F000C2;
	Fri,  4 Dec 2026 00:15:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343350;
	bh=5z6KznWpyhqmPsgVyvMAStGSvo7JHpZ3UYLUKPgCygA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZIK4NmTFmdq+vXKJd//pUQWXONJjkak5UW1RXWMtBwa6nj09s2sCxTCD6mLfnhChq
	 9aTG+L5oubM2G10xQ3fV0CV6HrvmI1UKn/mVx6BW3+Zlwb9e3Rlp064vbWOb4EF+dk
	 lnS2pky4QtdC7155/Z7jY52Id40iPlKlAGhbH9I+arMn7WS8bf9w0xssdjuMGBc2Kb
	 aOuyfFOsFvuJiB6txMjao08EqC7I+NdYwlxP3X8X/+D63UG/efDRp7+tRvSTMU5KGC
	 klhIcZ9EsQo2UzIdLASej7PljaVTd/jQQ16ojT9kqxgb0yuLKMZrhSh62HsUoYR0xO
	 GCWgp3W2HbHdw==
Date: Thu, 3 Dec 2026 18:15:49 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Dom Cobley <popcornmix@gmail.com>, Stefan Wahren <wahrenst@gmx.net>,
	Frank Li <Frank.Li@kernel.org>,
	Scott Branden <sbranden@broadcom.com>, dmaengine@vger.kernel.org,
	Phil Elwell <phil@raspberrypi.com>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	linux-rpi-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Vinod Koul <vkoul@kernel.org>,
	Maxime Ripard <mripard@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 24/28] dt-bindings: dma: brcm,bcm2835-dma: Add BCM2712
 40-bit DMA
Message-ID: <179634334831.1907582.16132825881081395111.robh@kernel.org>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-25-andrea.porta@suse.com>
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
In-Reply-To: <20261127122236.4976-25-andrea.porta@suse.com>


On Fri, 27 Nov 2026 13:22:14 +0100, Andrea della Porta wrote:
> BCM2712 has six DMA channels (6 to 11) with the same 40-bit programming
> model as the BCM2711 ones, each with a dedicated interrupt. Add a
> compatible for them.
> 
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---
>  .../bindings/dma/brcm,bcm2835-dma.yaml          | 17 ++++++++++++++++-
>  1 file changed, 16 insertions(+), 1 deletion(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

