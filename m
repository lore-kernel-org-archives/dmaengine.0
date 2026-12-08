Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736554;
	b=OFAfGuGNmZAkrdM9tgzXEdyxzsPn7Ds6Hpojx4z3c4suEvBRKN/htcJcW9mE8CIDrYHU
	 u2qwCdoQCwQ5FBnggZkPXq2jBn33hWbYzHKiQd+NWDh7iFJhb3OlZLlPcql2tfjYPrwHO
	 iKNBfGmo7k0YtI10eQ4nO1g6KnA4GkZ3DLPiWn8bXDogJxca+8fVuWkBXUSB/J6tQo7ZV
	 W03qeN6s8p8/yqNs4TOr84JHH3zO+/agA9QQDxOA2a22EE9qHTquI5z1lkoKsyyoici8T
	 bWmvBJe2lLDnNiXXBY2tJr/1KhWlPHiOSDunrUdU77zateWyX7JTsQ4lCNY+3IN0lxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736554;
	h=Received:DKIM-Signature:Date:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:From:Cc:To:In-Reply-To:References:Message-Id:Subject;
	bh=j15oV9v0CNHmAlwa8K9lwhuGi9JPaFpz2rlo1Gna28g=;
	b=ReJs+5y700uu1/xIZiOQyNAZ7flddMss1XfFf2SsUVAfed/9qb6pkMGKbcx5SeJYwkw5
	 fwZjzsp5U0Qn5996wUuHZZnQR0JGicxm8aWx9SyTJY41IFRGwm0TZQ1RFpR3gAOSPmFry
	 wgFKx3tsAo1t2Or9uQuwaDTeB/OdLcmUmquq2snGlE9k9KCSOLLtJOH7uAUPSqnUfGRQC
	 eUeIxCZzVlY7UMcdt9Vz6Fmn1xd5CsoDFfAQSNAVTqWuHyMqWAPe8ZmuSzeMFt3y3W/Mp
	 haoYLxI3bOj969yXBQ6x/TMuxLEExoc47N9TZnekiI2YVllqznyI8hzoCrLamDVlP+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KF8aBoiG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6453606A31D;
	Tue,  8 Dec 2026 13:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KF8aBoiG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 598D51F0092B;
	Tue,  8 Dec 2026 13:29:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796736553;
	bh=j15oV9v0CNHmAlwa8K9lwhuGi9JPaFpz2rlo1Gna28g=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=KF8aBoiGeD9mzBbvRTxD7pYpJLzVgCYmkrUyhyPOHoYsdxOWiJ8lfheSN0oLa6agw
	 1RMF5/nYJD0QCFcjoOVxnCAJjk/eX7c2xSmgqf3LPCLog9UNzIawsYYjwdH1V8eLpL
	 VCAtK+FMz/ouxV1rekKszKz6YxcIUBIzirfEOrT3jB1YkHNHJxCbK5Ci2/rlEMI9I1
	 WvOfovoYQDpebkozYHD3iZmeaTeyiT6mEDTxub4oU+I/2STGLZSx2/uZ7qYM0qZFfk
	 x/lHqry31uMr3YGsz4rlag5r49xd60IGgntuX7h0sJdpcnCk3z6IPeoO4TteagpiP/
	 y4ynY8QPKodvw==
Date: Tue, 08 Dec 2026 07:29:11 -0600
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Andy Gross <agross@kernel.org>, linux-arm-msm@vger.kernel.org, 
 Bjorn Andersson <andersson@kernel.org>, linux-kernel@vger.kernel.org, 
 Frank Li <Frank.Li@kernel.org>, devicetree@vger.kernel.org, 
 Sireesh Kodali <sireeshkodali1@gmail.com>, Paolo Abeni <pabeni@redhat.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Alex Elder <elder@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 netdev@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, dmaengine@vger.kernel.org, 
 Eric Dumazet <edumazet@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
To: Nickolay Goppen <setotau@mainlining.org>
In-Reply-To: <20261207-qcom-ipa2-support-v1-15-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-15-b8c03d7f69d2@mainlining.org>
Message-Id: <179673530542.3526487.10568862583682388397.robh@kernel.org>
Subject: Re: [PATCH 15/16] dt-bindings: net: qcom,ipa: add support for
 MSM8953 and MSM8996 IPA


On Mon, 07 Dec 2026 15:46:45 +0300, Nickolay Goppen wrote:
> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---
>  .../devicetree/bindings/net/qcom,ipa.yaml          | 41 +++++++++++++++++++---
>  1 file changed, 37 insertions(+), 4 deletions(-)
> 

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:

dtschema/dtc warnings/errors:
/builds/robherring/linux-dt-review/Documentation/devicetree/bindings/net/qcom,ipa.yaml: properties:interrupt-names: {"required":["maxItems"]} is not allowed for {"minItems":2,"maxItems":4,"items":[{"const":"ipa"},{"enum":["gsi","dma"]},{"const":"ipa-clock-query"},{"const":"ipa-setup-ready"}]}
	hint: "maxItems" is not needed with an "items" list
/builds/robherring/linux-dt-review/Documentation/devicetree/bindings/net/qcom,ipa.yaml: properties:interrupts: {"required":["maxItems"]} is not allowed for {"minItems":2,"maxItems":4,"items":[{"description":"IPA interrupt (hardware IRQ)"},{"description":"GSI or BAM DMA interrupt (hardware IRQ)"},{"description":"Modem clock query interrupt (smp2p interrupt)"},{"description":"Modem setup ready interrupt (smp2p interrupt)"}]}
	hint: "maxItems" is not needed with an "items" list
/builds/robherring/linux-dt-review/Documentation/devicetree/bindings/net/qcom,ipa.yaml: properties:reg-names: {"required":["maxItems"]} is not allowed for {"minItems":2,"maxItems":3,"items":[{"const":"ipa-reg"},{"const":"ipa-shared"},{"const":"gsi"}]}
	hint: "maxItems" is not needed with an "items" list
/builds/robherring/linux-dt-review/Documentation/devicetree/bindings/net/qcom,ipa.yaml: properties:reg: {"required":["maxItems"]} is not allowed for {"minItems":2,"maxItems":3,"items":[{"description":"IPA registers"},{"description":"IPA shared memory"},{"description":"GSI registers (not present on IPA v2.x)"}]}
	hint: "maxItems" is not needed with an "items" list

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261207-qcom-ipa2-support-v1-15-b8c03d7f69d2@mainlining.org

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.

