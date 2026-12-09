Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801790;
	b=e6lUOpXz86lmUQZmfYwVYGQhOWfoSLMW53m08+Juf5BGYUWWCQZtdC6/TDmkEcmV1vBB
	 nCIBV1KLFyAnoPJcxoxJCQu9MMlV4ODTc+rVFtN1va3CDkmWIJd7iuA9Dj6al/7A1rEoi
	 hTilyun67rnkvRmeEPFxZbRD8DL72o3Svsg1GMSmIjOoQfdO8sO00r8K4wxwUebGD+kGN
	 kLOSCH3G8b5lLEN/yBiRlt5eqWT5mn8yviRDc81rWCkscyrHdUZG9FhfA3P62zDFP6w8/
	 lRuCXTTYZJ0sWfmlAz5puSkkCacZjn56VL7MsC5nnBrSsJexh6WrhUJEtPsv2mJWJaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801790;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pdLuRWQDuei+C46S9BUmE41p2Qqo4/p2C/+/wDRoxMo=;
	b=plRn87uST+ZAt2kTIfhLr1G1KCKfMZkzG/+6jIwEJiKjULo3GUiS0oJhQhWDlfA3Psnl
	 25vhxX50cHckKmgw0TsAjP4c58mpEoqk7BY527J+4mOx1YKoEZED3g8UskxrLokuTPdCD
	 0x/hjJNaPqQta2LnQy3UHEBIWEFWS4jEs0tdoACXaSTX0tDFSBeARxj6gH19EZQXSUfnZ
	 vR+8FP1ZcpRRJU0qf+7UkbCVtDPpXAGOZeUefrbPo88T6CBDu53BV3I3y3c6arGEDmt6u
	 ZvMvtaoAKhUbs0Kfa0gD7MUykQKqH1AHlVKEC0YW7methoCvb257tDup1zZ7Iz3rIIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ww/lZscl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FAC606A335;
	Wed,  9 Dec 2026 07:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ww/lZscl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09E1A1F0092B;
	Wed,  9 Dec 2026 07:36:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801789;
	bh=pdLuRWQDuei+C46S9BUmE41p2Qqo4/p2C/+/wDRoxMo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ww/lZscln6nqBK48ZUJXW5Ke+66TBn8wbDAMzIIoVZv9kFf2ZgMkKx4v3r5KeI5P+
	 E/qTgOL4VF7fSQvRnlmDk8kfTVNv5H9fnbFgZC5HtlWBpIRZPAi61B6/QjDDGvG7y9
	 Ar4IVaSzhwtgh7Ok/Dn2U8ESmHGwH8oiSG1bF+nfCOCO8swdBvoldjNVI4HuUL8yqD
	 obsVJ8a7ln0OvSiybp86oLP33zwHCYDv8D/8JQkkqhcoz8/KYSMWLKZYqdBXjkBA9J
	 HMhGbX3ttmllQLWIns4xfupimhT+mY9mPfjGYcg2emE60nE4ee1NjVbIdcNphM3/1v
	 Wdn5kcEErUs8w==
Date: Wed, 9 Dec 2026 08:36:26 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Nickolay Goppen <setotau@mainlining.org>
Cc: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>, 
	Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andy Gross <agross@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, 
	devicetree@vger.kernel.org, Sireesh Kodali <sireeshkodali1@gmail.com>
Subject: Re: [PATCH 15/16] dt-bindings: net: qcom,ipa: add support for
 MSM8953 and MSM8996 IPA
Message-ID: <20261209-delicate-discerning-grouse-12d11c@quoll>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-15-b8c03d7f69d2@mainlining.org>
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
In-Reply-To: <20261207-qcom-ipa2-support-v1-15-b8c03d7f69d2@mainlining.org>

On Mon, Dec 07, 2026 at 03:46:45PM +0300, Nickolay Goppen wrote:
> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---
>  .../devicetree/bindings/net/qcom,ipa.yaml          | 41 +++++++++++++++++++---
>  1 file changed, 37 insertions(+), 4 deletions(-)
> 

Nothing here has any commit msg and nothing looks actually tested/built.

Best regards,
Krzysztof

