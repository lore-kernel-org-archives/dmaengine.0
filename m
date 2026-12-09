Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802752;
	b=Iw3bd3kccMfBSSNFq8m1bfy0RPdICMEFY56EXMFn9dBXjx92HamvYuK5us37kE2w9/N/
	 0L3ubuT9Fq+UIK5s/VDF9KXK6+7Nh8KjYW+mPPGzCmrHwKUg0ibYj7X+JIan5MweZqmSn
	 LhIJEcnpCVFdl/etIrYk6vKVfvU6P0kjVRxW1SKfbNUrFFahpqCXMM++7qM9/10c2PLsf
	 /NnSubkt+2FBvaT5DoqZcalFGpDrlRZyqwN04ejvlZWW0Na25dMuLHX0eop+sD8wKazZs
	 0jKDzPwy68lbmx9oFlDeFmd9E+8fBDKxinqCO5ob6NspNEsgOcpGAVzQZKiy8TMG3WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802752;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PpbBUFOx9wGZ84gnEloMjEIwqwjjF9IDzQaNB3VHsQo=;
	b=MKAUIPNCQr+EIg0s7Fx/PnGZHEjHwd1A9c5COitXGQPrpwm26FvfbZ+j08UVDdXdQ9be
	 cE3v5QvjfVFXN48sCxkTuL9KhEYsfNOmDFY1W3OTljkOb0qF4M8XwVHmpibi1aMqJeb2G
	 3vU4HZZRwYUaoBZoXi9IKCTMvoJMOJgJ8CZ1zVdLbNqDodKSOzeLf/Fbkxm1kTUz6GgcY
	 /Ks6ZnMzwkH0E/b0S5HxIQQez+FKgFKhmTCNWe91Ru8VGBiWgtuPE/p9fY8fzUHkppizP
	 2qdtbbcKFz3dwG/x8Govbo5EekLFl6XZHu6s+opfNVwzCb6b5MrGEE8JMAp/3nTXd3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X/+EcZMU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EB5A606A339;
	Wed,  9 Dec 2026 07:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/+EcZMU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3003F1F00936;
	Wed,  9 Dec 2026 07:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796802752;
	bh=PpbBUFOx9wGZ84gnEloMjEIwqwjjF9IDzQaNB3VHsQo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=X/+EcZMUtM3Mz028liyfqavspcdhcCW4gcYdeINLnA1+RmvJ0eQhdc/FQ3kKOj4dE
	 7P9WuiBCOdBlcR9Nza5vNa82430YTbk65JZrMgkU7kkPVvaYPib1eiOt5abK0WM2RW
	 Ksi6dNkKvdIUFTtNice/osiXI+HHu0qmgzb62qQe+bCWPdaVrSUg0uJ73PrB1QCfqy
	 HLnlz+8D/2HH5A7CIZoy1VSqI3n0owQ67CjStqR98h5BaOpk6F6q93WS6feOMhduc1
	 b6LoDIvFtVUCpZ1j0/FjBgDNsJfFTBV7jqyBApFdZq/C9hG9aTAcot6NH5agNxZODD
	 R9AGl3qZ5YmsQ==
Date: Wed, 9 Dec 2026 08:52:28 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Subject: Re: [PATCH v4] dt-bindings: dma: qcom,bam-dma: Allow memory-region
 property
Message-ID: <20261209-tacky-ocelot-of-control-cadfca@quoll>
References: <20261204-qcom-bam-dma-vmid-ext-v4-1-9498ec8cac8d@oss.qualcomm.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204-qcom-bam-dma-vmid-ext-v4-1-9498ec8cac8d@oss.qualcomm.com>

On Fri, Dec 04, 2026 at 10:23:03AM +0530, Vishnu Santhosh wrote:
> Some Qualcomm SoCs, such as Shikra, run the modem in a separate security
> domain, preventing it from accessing BAM descriptor FIFOs allocated from
> arbitrary host memory.
> 
> Add an optional memory-region property to constrain DMA allocations made
> by the BAM DMA controller to a restricted DMA pool. The pool is allocated
> dynamically by the kernel, so it is referenced through memory-region
> rather than described with dma-ranges. Access permissions for the remote
> execution environment are managed separately.
> 
> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
> ---
> Changes in v4:
> - Explain in the commit message why memory-region is used instead of
>   dma-ranges (Rob)
> - Link to v3: https://lore.kernel.org/r/20261021-qcom-bam-dma-vmid-ext-v3-1-299355e8dd3b@oss.qualcomm.com

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

