Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601217;
	b=h0yqodMQF4djQnAxXL0Nf3S24dNqkR4EbHoYZpiGApm5Wv+Zg/Sft3sneV2KKzw0UV+2
	 DVGid7KbIoypnrDFcxQhd09HEYt6lH+EmK32aSVPwYq9PP2JF/6bTDqTK604Xl7wOqKzv
	 eOJyDjEofjaGzCga/xcxEfprdMTM2n7B2MveQHXpMB6aQkhkx9Th/MYIfVHu25MloIDA8
	 TTIiQuqECy42KmKHEG2I4WeyXJPY9PyVS9xCifDIq1sPKmO4wsVlIb7CkGdtt0DBhiu+X
	 VidmOvy4cRGas0b4zvnNJ2DDvYifLPHlH+qe8sSBClt19vAJCQlpr8jMuEhdAxEJzAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Vr/Uyi0bRW7/WCbnhFREU82y4aVJ9tZP10TI52ZEImg=;
	b=HxO/qfjGzJ6iHnZVJIoDpvUvGYEg9yYh52jzDoj6jhC5Y6ST1XhUZrPWJPz2epT1cWYN
	 zC33AO3Jpl+k1iffSZNphj4vwEIYSn9XFfdrneKRXLQxJhdoJLhTZDp3TCnBRdMfHJJDK
	 4mNUDooxwXqjMhd/eYNFUTOgk+RGmxCQ1QTwCOfTgtRp3FopJwUwx5oJAQ87eLTn/vU8e
	 GuIfb9IybVXP8JvLFOce1OoP8NlSo8nBzeLwAnZSrgoepHHijasrFPRrz1ywXDy0vebP0
	 cdmS9I34iZrljIPDygR3lcbFKlNCe/bdyoWiFB41iv/bUn66azPhrlDfsg2WvZrGlIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdXycqPp;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58244606A693
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 13:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58244606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdXycqPp
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5678b92ac1so288044566b.0
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 05:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601215; x=1798206015; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vr/Uyi0bRW7/WCbnhFREU82y4aVJ9tZP10TI52ZEImg=;
        b=IdXycqPpKuYKEK2l0Jiqgqc56mkc5O/H14mnqY0Ayf6S2h4nBAA+pe+9MZhiBzl/8G
         639lSKeGiJ6miENBi6grKwgnvprjFsntVXaz/iVJSJAnRM4RbMaa38bRLSqQ3t7mkCIV
         1Dyq6OM50vUvjZ++WBq485EGZ/zmUTVK+5V/RYajalqlemEvveRyscomT00UL//VwK9k
         YUBf3Xbta1HQ2gIMa1/JQcueFMFP9zLaIPELaYWqisin9W9bbHyZT6c0yc5FHTtNod6A
         ImhL5ReD0LdV28wTl5WyduyGgO7q7vM0VjSsut8rz+/Ou4kdmUjNeObcHiBJb60UOH/M
         mWyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601215; x=1798206015;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vr/Uyi0bRW7/WCbnhFREU82y4aVJ9tZP10TI52ZEImg=;
        b=iGLrJoJmZ9o7IlgdxUDKpEwX7X9+7sxkvh8NpvFXkOV6ZuUEFuNN9189uP0Y/6XOjv
         ljN6qNwnIsbXXtY0O/hvbRCMXij7f7ci6TaIR3c15MLoip3aCCWJhemlTNNn71tq585H
         BIJC6AxwN4jGsZ/nTF30fq8QRXhs8r3bNWe+BH1Dv3UFLPU0egJQIh1YsEbbz6ppR5St
         Ab6H0eA8FYrv9j9o6bkSmn7+3TWVxNhLiN0TkZ1a/x7AT8/oOOpuiLoCTdkG3NZRobqm
         Wmdd9FfBFjBgW0LETQ0ZVEvOdicnFhlT+qL6cPW2bSD8VzVCaoBQfk3E2/Z2fYmAAak4
         DCcQ==
X-Forwarded-Encrypted: i=1; AL+hErF43wq80mGLvIfDcbTcWsEpzzAhLIB8k1LzRAoRnXkyIk2rpIhpEcgPiyKzgtOUp2MciLralp7WESM=@vger.kernel.org
X-Gm-Message-State: AB4q+uElmCKLNzbePU2G4OYfF/0R534R3Wbj5iADLRj31BNEx8d74zAO
	rcpk3lUggCBFizvyq327NA++4uw+W6KbtZJ4xJNUj8IP/ZRnUlNbS3ji
X-Gm-Gg: AZFdTZelKYpCPdJRQvIuuHvEJVUoWf9U22PFfAiRqQcGUA2noFkgOisRMht76IFkSgx
	ArKC3qFdteZ9qrnCEyzqD9HDHf7oUOh9SIO/gBF5/0LLxheyLW91B/EPzLdnyYMgJW9U65l28EF
	fj9fB0T+LL1KE+rceObznmCUF3NVXq6BOkjuKb7JE4iR7Tv53K84p4Qc85K9N8kmhqp0O335b1A
	0Yr2lEWMIIeyNNyZzsHOxoKajq5bq/xmNFov1YAXjkTd6U1l7RXe6lYc/cTJ5DjEiHwKRLoiM1Q
	s2s3bXqLVfchPQ/DXe1aD28hVtFODEIypn1gfMcU+h0x0pBNmbVgPO90Skub73fGz6JJziIs8Zb
	DYVUSC2xzOnx0u4L/m+7XpH2i8OE8GCDPRfrBJhtVhPXitHzSV970/0Vsi34fIwQpRCJ4yAmoN7
	Ap5lAJ8j4BbaOLCVMgkBNKMRLQH9eXDGPZsQPPhsqsPndrlGXGv57m8gsV3vKfS2sgMFHh916B5
	Ldv1F6+Tgs4U8WI3qiMzMjomej422q0dWgQpok9njG+8GOs7cKuN5gMHjgAsjjGTsj4OAHpPSY6
	NFLRhmm4xnSuXi4YnPVDUKWAhqFJTSzD4kTxoG8a3GRfySZd1PR+g53EvJXlfTwi
X-Received: by 2002:a17:907:968d:b0:c59:8ea9:91ec with SMTP id a640c23a62f3a-c598ea9926amr30766166b.29.1797601214631;
        Fri, 18 Dec 2026 05:40:14 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf0absm262451866b.57.2026.12.18.05.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:40:14 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 18 Dec 2026 15:40:06 +0200
Subject: [PATCH v2 1/2] dt-bindings: dma: qcom-gpi: add SC7180 GPI DMA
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
Message-Id: <20261218-sc7180-gpi-dma-v2-1-60700ae295c5@gmail.com>
References: <20261218-sc7180-gpi-dma-v2-0-60700ae295c5@gmail.com>
In-Reply-To: <20261218-sc7180-gpi-dma-v2-0-60700ae295c5@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erikas Bitovtas <xerikasxx@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2

From: Erikas Bitovtas <xerikasxx@gmail.com>

Document the device tree compatible for the SC7180 GPI DMA controller.

Signed-off-by: Erikas Bitovtas <xerikasxx@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/dma/qcom,gpi.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/dma/qcom,gpi.yaml b/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
index dc7bdf7c4201..01766475d1b5 100644
--- a/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
+++ b/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
@@ -36,6 +36,7 @@ properties:
               - qcom,qdu1000-gpi-dma
               - qcom,sa8775p-gpi-dma
               - qcom,sar2130p-gpi-dma
+              - qcom,sc7180-gpi-dma
               - qcom,sc7280-gpi-dma
               - qcom,sc8280xp-gpi-dma
               - qcom,sdx75-gpi-dma

-- 
2.56.1

