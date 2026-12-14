Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244185;
	b=hqSgkKsztPfF5IP/KQJ4yA596TMO0WQrgUfhPkZOFJZOM7oRrpkAAUStAmL51j740I+c
	 SRf+lfDE20uhELoGFGmmoGyXa3GSGIQtvolqxuUStAarV+jd/XjbmgaXXuOELoq5UJguU
	 q99oT/ZsWVeEoUQ3dNGnKmZ231C3lh4x07LJiCYCcVJSJdGyh7yjaBW9uqWEbXGYZsoEb
	 4YOOkt1Ql0OUwGfkXdSMURiFpSeDIwHNdaFuH0nLld9YY+3ZXwk40MCCA8Qn+Mur0BpjR
	 Za4ooEKb/TB6kONS2F78WsaZVgtEaJgNPHCyMqT9EjwCPhQzzNOQ61Y0T+4ILm2k6Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244185;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9OIJ4dGf2t7hTLjOaL2Phyk05k9HTInayn+Z0fNas4E=;
	b=J4fT08E+mvodkOPPmaAa0gbD7wP83SU5ogWfTpxJOrEsXqMa6Da5kJZLdaG0OOXoQMoM
	 D/rSKLHSAmHHOiYZ52eJkRk6ka4v4exkcn5aijHm+/oBSFRm3Vg/8qr+cQj+duStZFOfg
	 nwFk8iymRErQ4f2MR9vshwcIwWAN0TV7aGR+jvN9qlc5jJ9nmW2ebo+mvrgLC0znSb2F4
	 eJn1njBa6oNjjAXr0BFbLJ4Z2L2ERndM4+1IcSF2oY05JvGtOmhqThnk7LAq9OibY7B+G
	 B4v3kEJrJZgC2L2w6AQYkU0otR4zXM8nhIOVmHlBCC78EbXLL3KAe7tIgPtbJmZaKGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okRYrsJB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1821606A31D;
	Mon, 14 Dec 2026 10:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okRYrsJB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8427F1F00936;
	Mon, 14 Dec 2026 10:29:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244185;
	bh=9OIJ4dGf2t7hTLjOaL2Phyk05k9HTInayn+Z0fNas4E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=okRYrsJBzZCgWK6vIu05ABHVAzeNZlhC79wVuqjPPgIyj9PlAtZkccucKCdJoJGzR
	 cnd+/3/XkeF6DXj8RwcOu58ofS2L3biFye0l4sd2DyjG1vTtNXrcbmL+GB8x8xqYIZ
	 6bc7hj04e+153nq4q3qZB+UPR5yu44HDRG6fR3VKHJx078w2xS3HioHsUu3gc+QSy5
	 uwmq/4fCgQ1AkyxMY1bvstL5JrWvVOtMq+3tJNjfhnASxzcG4XWf6/qx5xJiuVc0Ej
	 chapWtGwMIDm8lz84ukEMBzXSnSwbNJ0cyzpImqnht0xijGL/k4NskKD1cDW9rQwDp
	 Z22OgeFINQCig==
Date: Mon, 14 Dec 2026 11:29:42 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Baineng Shou <shoubaineng@gmail.com>
Cc: vkoul@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, Eugeniy.Paltsev@synopsys.com, Frank.Li@kernel.org, 
	dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/2] dt-bindings: dma: snps,dw-axi-dmac: add
 snps,axi-dma-2.03a
Message-ID: <20261214-durable-toucanet-of-masquerade-4fc345@quoll>
References: <20261210065513.429109-1-shoubaineng@gmail.com>
 <20261210065513.429109-2-shoubaineng@gmail.com>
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
In-Reply-To: <20261210065513.429109-2-shoubaineng@gmail.com>

On Thu, Dec 10, 2026 at 02:55:12PM +0800, Baineng Shou wrote:
> Add the snps,axi-dma-2.03a compatible for the 2.03a IP, which carries
> the CHx_CFG SRC/DST_OSR_LMT fields absent from the 1.01a register map.

I think more of non-soc implementations are discouraged. You kind of
received already feedback that a specific compatible is expected.

Best regards,
Krzysztof

