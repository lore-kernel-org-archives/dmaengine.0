Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647606;
	b=msRmNJNh6MdRadqoOibEiC5jSCPyjRjmAxKtzlhBzuPIYrEYYuozCdyNXTcUb+Oc24Hs
	 81ZW7Uz7PkCQIhbFGfOr1tAWm1SyQw1FK8VDIxlED+o3s9Z25Q65JzwnhEHBKdYgANw7C
	 tTyGXrfqGXk1nxoyOyFYVJPxrL6p2sov6Eg7WXiTf3jL4djdcRbuTigUOGkawLM7vcqMl
	 vdwgya+Zrj7on3pq9XlliyJLZJAVO+7AqkJV1SO2R75TDfdtXbTmv2eRFIGBRHhzsLMsv
	 KGebM3N9osf/Aa5+vzSfi8IeBJIahhBBNp9a0SLMzy+SavVck9i50tdzhGX2YOLF4IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647606;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=c0CmlfE9YHvnQKUPO1N4/ZaHuGoqgaCe0bGNKtUEkok=;
	b=wDPm/8c4oH3nNDmjQVBTGr87/FcUcyXePvEufqR2qyftOyqz3Ii6Rpq3HWubv90PRE9n
	 c0zPjg8GRfrC17Q/Mck2TBpJNR0WO62DE8T8XCoS28wCmn0tEWOHeUPOJLEQA/uonPOSb
	 ST1PiP/hG3V0iB9WzulCvhUPXshQQLNblqTpwcAdvUWCTA2xgsQxHTmNowRpSQKCCHhQi
	 zuZ7Yj1b2f3HfNWVNyYelsH6pggsTV78VqSLO0Gm06bx2UKlb0UKq6MYAnwGzHHPV8peH
	 OK1fYohVyegStOntJOLE2TlM9D2XDNQSJpd1kRa3+O1K17pj/m7IKfM4NmzdZRGBsTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=u4TD5BKT;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b="IUNbaC/x";
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E1B60A3826;
	Mon,  7 Dec 2026 12:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E1B60A3826
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=u4TD5BKT;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=IUNbaC/x
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647600; bh=c0CmlfE9YHvnQKUPO1N4/Za
	HuGoqgaCe0bGNKtUEkok=; b=u4TD5BKTPTC2jI7OoYvsIQoEPR7jf3bbODpRpWK11BYc7vUcGT
	RmUtDGv1y2AMOx3IWjGQzauvHIWXUVO5Z/Dw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647600; bh=c0CmlfE9YHvnQKUPO1N4/Za
	HuGoqgaCe0bGNKtUEkok=; b=IUNbaC/xcPWqJcIychcxvJTb+A4CUkCIgAdAxvvNoO1/LGbFBS
	oO1bVpw/ifVX7rnutZdI5PYzNVBVQRSrXLRkT060p21R7C3G91wRHbC+TuvMgIrXggM7Y200NfP
	G66J8My+SFvIb0XyYZ1sDt4s0x9VtqmQnZR0kJ2uYMEeFBK6ZERba3v+GS9qIwY/JnC0HSBDKAt
	aYTqbwotcObjFXYBToCbBvtZZqgeVgwVmMuTJKRBqshNrNQg0nmmmTom5+PHOOb74DPeAgkirlz
	vG1MYD8vvuOAF0gHaOSBPqZqQ/V9IRbr+xLgw+Ic1tPfPaPUx5atxXnMk3S0U7zZXlA==;
Message-Instance: m=1; h=sha256:wo/Gzk2434cgR/Ru0iiGpz42X1JLk754WRVj8kp6
	k84=:1EtnsNrOKJU6XteWz2OPwuTUONB2vFKrOenEJBUapJk=;
DKIM2-Signature: i=1; m=1; t=1796647600; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PGFiZWx2ZXNhQGtlcm5l
	bC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNv
	bm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5v
	cmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsr
	ZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZr
	b3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRkZXZAbHVubi5jaD4=,PHNldG90YXVAbWFpbmxp
	bmluZy5vcmc+,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwu
	b3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5r
	ZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2Vy
	Lmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:HkV8+2r2bhl/AVaVgw1o
	GeGOIXIqyHGI/zfnBf1YFzkVaUyZH0AN7HeHjnCpwIeHtA3SRXzX3ylLlUjXjgx3Bw==|
	v2-mldsa44-20261206:mldsa44:2ss2/ELi+eV2m4/d192ca2nTwpvuJhYaRXtYUSv2Au3C
	iL03FjgNw/7Bzn3pQg8iH+j16ZZUtk+lYk7X9mxplkgrUJLioALugF7+qw+sjngRCLDPuVHn
	DoV8ZFmYn56hpP1WkUMVzbTIKU9xUQG6Eh2yr20+jZXPR1BBVq6bmyIPdyDNVlMkzn5cN0Dq
	BCGH482WrxwAaBm0iaIk5tnL+Axcc8S4EokQsMp3wBNwbOzvHKaK33XByfbJ2FBzcnfbPnmQ
	5hRiIm4mDhAiOvJNMiZORn3+ThEHHlCBnYenChU5WBwgLvsv9r7u4GpkbH/rLfTNT18zAKRp
	hd/uIGgPtnTRnaoJ0WTICX9Zwam1ITD/BMQ4f0sy0RQK1hEkOc1m7pcBfIW6NodnucbpoTqf
	OyMcRM7mi8y9ql6NBJAS55HHfDD0cQsKe3YbE95fUowQmV7tGolIAfTBx4gPx9i8Mg2nbafC
	Mv1I7uPUNM07n+ZC5WtgdqNpK57AeE2jVeAchn+AsFm+c7vJuhz5717+OERzy+U+b3AiXByl
	cCfwlbcL/zqPSYcBJjFq5PTHD++Ot//rIdv7FstYYav90APd0nh/Xyohu8PjeomO6lkzXOPv
	22XNWqtowRuUy8pJDYVFDdJQJiOqIz4rmAQkLDLKL+VFAf2KYBexm64Qwy3JrgGDHhBiBBW+
	HltlamdC3RsbcXf/ysTA/GIGNJWdjFzNql489pwVf2UwKImYHC0n46CUG3l41awEmXaaWSpC
	FANAkXJXJ0SO7VoOqJFVRYJ9IsAtG3/ovuBZ+jczC+U3GMStzeQOhn4Uu/Zvm0zJL48LHH9e
	6AKAEpVKcYTz1Cr9A3/WOaskifN4wi1AqNpIIlPTFtP87d3Y4NmRwggmQhvLiP2TGawtRoSy
	0z3cCqpsFLf4XrwCQ3Akd8a3P4BglpOuwWpAelN7Dg/tI5O4ZnC0uQqxx+RQJ8G62ZQPAgTw
	ftsYsfAWiDj0hjlSmz3XacXDubsLrJMheooYJkiW4D/DsMK4knXszFAoxEV5Pur5G0o6z8oV
	btSfIXaIgORoeUjI99bu/9if4grS71yew5+NqTQC5+fdP7Ymhbpp9808nrvF9/HyXo1i5c8s
	t2Cpc+3IadF7vCgcmL17kzfakNchqFI7lsJijHBVkeEQ1UHd1xNjCCrHZxIvDULp/JYxkRCH
	7Y5F65z3TTHEaFlYHacUHqqI5B57Ry6HopQWNXt16U3PYBhRiZ/x/wJUzsTNu7+eGjuLdb6g
	V1Ak4MgraFFmoxchVKBBMdGzmrms29gDhZcy2PQ8xemudpRhJSt189KICfTfVFl+ttYnBIzf
	8Emz/4YfKRuH8zmY/rzTiLjHWFJyn34fw2AX2bZzhiOlYHgK4rMSnBAe+FHY73jpxp/TunwE
	shpDJpEksLdr1OxBqr1/ZbzWL+55/2pAUhHI4+ywCjZmHF/drSdPMXqO3dxkQknRYfwxxidF
	BkgMOUJGenLkVe6y7ELi6piXChNrswjGhZzxGx4qFk83qE5DSwiPH8GgwxlYDLrnq02U5Xh2
	kc5lFGj04THTJsgjBqNqX5+7tVDbkD21nhwld0sPqjXb1usZMHMluj8n74EDhIKFEGFPDrmI
	YTjNI1I64bReXFwWdURhboyXm/C/JCW+TMNGWC9y/ufvbIYsF0EoSriwoU2dF9QEzR5SCZP7
	YKSe21Hu0P2wPfcS3fYBy9TvLKu8P6HziaeFZ5f9xXm5BnDPoP4VoucHdMjECw134gvdeOU0
	HwMVTSxG6bWUtapg+nJnn4V545/n1SYwx5wpQqInVGE+RiDPrWQNXOq/F75HVSuw2MtV8WYl
	b79IljvnKVeg0CUHKMfp3nQkME/E/qy6sVU/txAfTso9zv2rFDxXGjEO2HENccYv8Xi0Pbag
	WM/+tvhu18OeB6lbQpxz3SkFx4YTMIkI2NMMB4OdqkY5xXylUyySloETIEriXgYI025bfVL2
	GjKTQhL/1BufilRTBzqb268K7yHWGEq2cC/YmRq6JKNqqpGwULAgsslyBhWmKA1OUgDBHN0R
	2qESJuWElI7GS7mr3Y11lQzZQViaLXiEKS90pLCFQC3c1sBeXv4fuE7VVT55NIaR1lGFuspd
	sB1KNr2Rs300p07+CpxsXIqTk2yCNnJTzZhNT/WU/+gjeXVMx3jb/zYFeC7hySVm+QfgwejK
	wfFg+GDcto3HDmCnfjoJvMKXtEc2c24zWwOdlah9JFjH5ndP1mA7qkplXPzhs4wbBTzvaaFg
	m86AwiUji/gJq5faK5Na05WDyZLWrB087/pEUv+3cpkqGWWFLtt3nRYqPc7kMzCEuyblu6YT
	YZdYYCQatSrFF/VThVgZ07SpVCmgQaskrQ3jWvxDJictFarlAOnql4aYAHeCr5JFQHzYJwjN
	GT4G0AfhkrbylhIu3U0EqyI7N1CMrV3DiVOUnHhWkhrpgB6lTTK9YZ93BVUKySV9MeQze+34
	SEBooJdLWo2HEPzH03I/mzPjMxfYBwIy8fT01fH2e4/8ILzp/64meMeJaQ90awH9JopeYcVA
	klBFaKOgovrxgIQtekPPIUlfpgBwr8SwFc/qHjbOaSqxd2nvAaHmAhveUe1c7VX38ngMObQ6
	A02+p1e8PZE46XkHGVn/kFB1aIcVyDZndMkfPJsouxhyaAbBbbJkr9WFo0hR5D0WK7G/lPfx
	a9E2nwu+meLKMR8saWX1FgtP1/HwAlJUkKt6h+33dpCZFL5XvvuYh7odMTcScfA1UK3Zc0aa
	wXoRkwBTY3O7X2q0N30v2k5Xdq5RkOOwS1zA6n4vwoRRLqySGRigGVAGq/1Qzzgk8Jd0LYdU
	bm1GEmQkSBbC15r5WNryB5IjdWDjDuw1+/LUV3yntof/vwI0cpaDqTXQ34bPdrDqjyZ7Nku0
	+uVkdbDSYyn6CSVsVohnCeeDG0gEMmz25G9vcdhJuYZIIOv3eSdcLZyoFKUX41eb5Nr4ttLr
	eJriILVKh6Gs/j8pYSl+MZl1qsPNQNtH5ApdkKhrmSrkvpok/gnAE//Jfujw7T2JVsbSqfuV
	ITQqjBz0FPSX/ZkX/HC3vfip8xC+ifkiwddtZh35cGwwnDkjNkNvdYGnra61utng7wEDE0Ve
	Y2mKo6iyucrM4OzyBR4gMEtNWmdtbnaAhcHFztDnCAkbKDg6Um95e5SYoq3a4OsAAAAAAAAA
	AAAAAAAAAA4fMUI=|v2-rsa-20261206:rsa-sha256:QNyzzXWX0d4pca3uYns8TQ326K32
	04hEy+hjz7xzdgkl4/QKudN+5ucVm26mixqn+TbObRW2Ltd9ti2gL+4SKNOM1+gIgx3n5+Up
	59pukd8ja3OgMHNLC/0mDTfWU6wtJAT9DDQCHDmzcSlx9qcgRDpQ/ub7uD/koXsd43OaLz3W
	hymBJHXZgCsLjpIHymBLfsC8o0hbGSbJjAdYnO2/U1ml97RQIi2nquYLDgQSpg7N5qlTZ+ZU
	dsat/BSUBxwl8CeeKuW73+trBvq8wMclvdB8lqvAcQLEwOTKDRzRulA3uxz6vPcdWHrf2IOW
	d5XnjvXgurb6jsiOi/ddbvkiuQ==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Mon, 07 Dec 2026 15:46:35 +0300
Subject: [PATCH 05/16] dt-bindings: dma: qcom,bam-dma: add IPA v2.x options
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-qcom-ipa2-support-v1-5-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
In-Reply-To: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, 
 devicetree@vger.kernel.org, Nickolay Goppen <setotau@mainlining.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647593; l=1560;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=1EtnsNrOKJU6XteWz2OPwuTUONB2vFKrOenEJBUapJk=;
 b=7McjZiAcE3ytg5f0PmElJGfqX8CQLm7ml4tTfMk/f/q58OssTL+XdBLMYcZ8X8mJnZ1vzgEkF
 EoCW7oTZ2ahC350L5TNf0s8lMO+J6goBudoMf1Q7W/VPRvfFh1AeD6k
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

Add the IPA BAM properties used by the v2.x IPA driver: the
qcom,ipa-bam flag and the event and descriptor thresholds.

Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 .../devicetree/bindings/dma/qcom,bam-dma.yaml      | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/Documentation/devicetree/bindings/dma/qcom,bam-dma.yaml b/Documentation/devicetree/bindings/dma/qcom,bam-dma.yaml
index e72adc172af1..7179816d3a9d 100644
--- a/Documentation/devicetree/bindings/dma/qcom,bam-dma.yaml
+++ b/Documentation/devicetree/bindings/dma/qcom,bam-dma.yaml
@@ -69,6 +69,28 @@ properties:
       Indicates the active Execution Environment identifier (0-7) used in the
       secure world.
 
+  qcom,ipa-bam:
+    type: boolean
+    description:
+      Indicates that this BAM is the IPA's DMA transport.  The IPA BAM
+      needs the same global workaround configuration and thresholds the
+      downstream SPS driver uses.
+
+  qcom,event-threshold:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    maximum: 65535
+    description:
+      Event generation threshold programmed into each BAM pipe.  Used by
+      the IPA BAM (typically 0x10).
+
+  qcom,desc-threshold:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    minimum: 1
+    maximum: 65535
+    description:
+      Descriptor count threshold programmed into the BAM.  Used by the
+      IPA BAM (typically 0x10).
+
   qcom,num-ees:
     $ref: /schemas/types.yaml#/definitions/uint32
     description:

-- 
2.56.1

