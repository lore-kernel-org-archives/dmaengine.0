Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850998;
	b=VncccgMeoU8ktBOVUw9GybEPK+c0zSseAlkewDHc4rBydzCIYjngBWbJYIHrefkQQzSt
	 slrMsKDf6BnttaiQE1/f18tUlR4KX5DZtr0sahUwztQZ7g13Y0TSdpUEN9ckLhP5U33g6
	 XVbDR2eIscdcW9ZnYY3JEPuJchMBbL2yxsKQ/Fz0NcLoHhGzI5gBFyBdTyKimVqbOs9K/
	 42Le+sRaupymMdbFC7eO2krV/JAKKV1Klit4KWw8/0RhNUkkwZpUk/x73APhXa1mYzjab
	 M1hp6dIbymBtoGKogM5JO588FDvrNAAV+LEyS18e/N8okSn0gyUf7BlGH3gL2ZhwzUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850998;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vDnasLkwZT0JPToXD+5SE0F6re0uaBkMYzfPBCVKesg=;
	b=Z+3qasXNAneryzBbwTIy9fuvX1iKXDUY7GlorJZ9CchkJczcqYsoniZEya8lu8vJp+rn
	 cUs50534ZSpeJYRmgsCCZhTmnu8ufryzve1zjhIOG0Nz18cEuqJZfYoPnzxWyaNvWpkaJ
	 poEmnKrOcdMT/316y526t4Cv1dYSGZUDB9Ld0O8XqdddmzHEN65QLWC2miZ9c6rGRvubs
	 Cevqd5QgjXPW4gVUgvIxQw4AdlFFgiPZMgUxcyFX/PTHkdcnXzajY2kiS7wetFlyPLbee
	 f0IDJng1r7gBWbLMXb7EVCVNdzAjb19lP6IJO3Eggf0yxIRqfgs9DbEbO1NPxrWlE5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJYnFcsl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D26606A332;
	Mon, 21 Dec 2026 11:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJYnFcsl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E4211F000DA;
	Mon, 21 Dec 2026 11:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850998;
	bh=vDnasLkwZT0JPToXD+5SE0F6re0uaBkMYzfPBCVKesg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SJYnFcslogRAV7MvIhYWzyMEMpfye3sRFRlQu1kSl15sBQuD0pqyIy9B1Iy74KSjZ
	 uPYdGfR9Lqfa3LltjPJR6aiYve7V7S4nfRFXfOnhoCh5gRJavv0FIgqYPKA26kWLI8
	 fcQIucm1UXOk5PL3BxEIkoxE+KHeOUYNu9i/6ckwXaSlZKU+xyIyTfu9Z2qJP7BQxw
	 NSaY8Z5xBppexqUZh1B2it+DF6wHrYUTRGpX7QTm5Qq8OY1LDuB/OgAIuPy8BoRzZM
	 wwK3SQr/AcGsJAHhjQjOYYupYJN4kM7kXNCIcnKbGcZ1ghS5TkRkXnu1XXqC3sozt0
	 to5NShH2c53tg==
Date: Mon, 21 Dec 2026 12:03:16 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Frank Li <Frank.Li@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, dmaengine@vger.kernel.org, 
	devicetree@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: dma: qcom,gpi: document the GPI DMA on Seca
Message-ID: <20261221-dashing-lemon-chupacabra-bfafe1@quoll>
References: <20261211-seca-gpi-dma-v1-1-6c5c5bdb48eb@oss.qualcomm.com>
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
In-Reply-To: <20261211-seca-gpi-dma-v1-1-6c5c5bdb48eb@oss.qualcomm.com>


On Fri, 11 Dec 2026 15:32:22 +0100, Bartosz Golaszewski wrote:
> Document the GPI DMA engine on the Qualcomm Seca platform.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/dma/qcom,gpi.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




