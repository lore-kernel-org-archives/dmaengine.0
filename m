Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647618;
	b=TwGoZPvd4gT8ijMUF6aZ3iWKajHThgg9gqzqOYwxVMfktEOb9pBs9Kyezu/Y3eP+PiJA
	 1Fqf6QusVWT2reifKOxAJDxSNDfsH9MkFfLfH9WXyVq1tFtvXBq0uBGZ5yB4CFBfk1nEg
	 got9RWUGEuDYsdWyo5mcCXg3ofKXtdD3j/qXtIWzvdbaitvRvoHKA3n3Wd5KXZGFBEO/B
	 xzYSWzgYcR1HUsMFTWYGZSUVCZNmJZZOf+8+HO0gRCADfNN+33TNclurwQrfREALbvw0L
	 AkmY2YmMuH4IBUZ9rNBYayeRHs66Z4rMLE23i+JaPIxh7qrl2nAb4yRgLQThyRuIZbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647618;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PguAbdbPVszuSiDcTBfI6SxIRV4LRHgkbbsKxx3OsSY=;
	b=JV7z0duIUP+sBr1z9NwMxWwGhYiaSD+BztHeAvDOwvUq81eUKkSi7EmEVqNBgXAc1bWb
	 pbdBAQYT4K53bK135IhyE0NkEbMUrKsL+DMLKJEhgwQ3Dn4a8de0SS1dRllFMorjE81nB
	 06FOJ69fT1aV7+JUQuRrVRZk5/eV2JiLi8w3U1DNn5WmVsy19vXAPF6nc97Lyou53dfTM
	 SVuFvlqr5kk4eBLMgmI4+bblRrn758Lt8bC4o1GxdM9WQAPvICrsfuI+J5asQaB25qxlf
	 kAvN4ebxdhmYSZNAwLP3Y2DTXoo0iit0Z0SFn613IY4Ed/jSJixpDafTj3YHqglJ4EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=L1uCc5ia;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=JaYNwamp;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 464BE606E9A0;
	Mon,  7 Dec 2026 12:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 464BE606E9A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=L1uCc5ia;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=JaYNwamp
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647612; bh=PguAbdbPVszuSiDcTBfI6Sx
	IRV4LRHgkbbsKxx3OsSY=; b=L1uCc5ialQUagisu0PDbqcDkpIa+kdrGKzpvSzDUzcFSh7nfbw
	l4vGqw9dwke+d0xIgg5SP3AQ+nvujaqmA2BQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647612; bh=PguAbdbPVszuSiDcTBfI6Sx
	IRV4LRHgkbbsKxx3OsSY=; b=JaYNwamp27u4POZ0Oh8XaPpDGW62ogM+7lrEfDYD+emUsQ65hN
	U8OTF85tH+son8/7mjgVdQ59H49P7CXz/5AL/2jHWe3eQjjx46Uia+Ta4vSMX/qyiFPXhB20tiV
	Bf/MFl4RkcONKv+PoFoMSODJ0kU4g2oYwawDInh/7nyx+PJL/RgCIgxu9e09pCcWGW5YcFaRzWx
	iYsiTE5Cepq8GvHg7Q+UM4zG4Un3tTvQ1HREkQIzKDPavQN/CKj/PTqyoEG08AQSlND1aKT5Uhv
	xlh+5viIZ5PqbaLTvsnKhlOJO7uy+7b9rl96/s3IQp7aefJF+BANRT7B96+SgQOOb8w==;
Message-Instance: m=1; h=sha256:U3Pyl94lybAVJibbgtHxFsUOL/aDuxWnn/PyhqWq
	utQ=:KyCrmDDYv4nEeM9HtYens7fCaPa6en59AIjgUtS5KgY=;
DKIM2-Signature: i=1; m=1; t=1796647612; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,
	PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0
	QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtv
	bnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVs
	Lm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRk
	ZXZAbHVubi5jaD4=,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJu
	ZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdl
	ci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2
	Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:YfiTeGp4l763JXiD
	A50W19mlJ+K0ghz8gANcEl66ydMhkV7+xoSiz2o0aq5gadnENejOqxwiBpY9IQouvR00Aw==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAAA0gMT0=|v2-rsa-20261206:rsa-sha256:T3TXDcXZtsJE2ApQmxaX8XwXfF2n
	5jYkjurgezRqJ6kXIsJ/0HXs9tKQShjThkAsAjx02lwaTvYkod13emw+lha03FJ+8nlgbRzi
	dEz14MfiGMLi6NSFkRkMlj2j2vSX7shqPwydlxkGMVlkhgE8dcgS4F5VGclHDmXyLV+5jBIk
	7I5XL+D7zsh0fcfGIPCkNhuzRWnUnT9pFnNWawCOoS6bMUJnYbq6Iyeeyvay/m2gySxYfM0K
	rwOxzhc0FMmhLH/SpdYvmjTISAwAC66OeMfg2Gi05qscwHWVL+vXkTrMz4G9xWTt8pW4KaVM
	0jjRtVhHqjt/CKPYiEP6Ihf+Ew==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Mon, 07 Dec 2026 15:46:45 +0300
Subject: [PATCH 15/16] dt-bindings: net: qcom,ipa: add support for MSM8953
 and MSM8996 IPA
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
Message-Id: <20261207-qcom-ipa2-support-v1-15-b8c03d7f69d2@mainlining.org>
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
 devicetree@vger.kernel.org, Nickolay Goppen <setotau@mainlining.org>, 
 Sireesh Kodali <sireeshkodali1@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647593; l=2645;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=KyCrmDDYv4nEeM9HtYens7fCaPa6en59AIjgUtS5KgY=;
 b=jVnN/T6ugb6w4F3xTICTNMGk89ItrAjiYn5U2ke0DGwzhHbGgy6hrd6+o2jZQ034tvKxBb+yB
 n8MtF2gzG7mAjyGtWJmyF0664O/T6LRYXa/Q7iJeXWu802Usx6cacTD
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 .../devicetree/bindings/net/qcom,ipa.yaml          | 41 +++++++++++++++++++---
 1 file changed, 37 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/qcom,ipa.yaml b/Documentation/devicetree/bindings/net/qcom,ipa.yaml
index 38e3830512fe..49ab9daa85d4 100644
--- a/Documentation/devicetree/bindings/net/qcom,ipa.yaml
+++ b/Documentation/devicetree/bindings/net/qcom,ipa.yaml
@@ -45,6 +45,8 @@ properties:
     oneOf:
       - enum:
           - qcom,milos-ipa
+          - qcom,msm8953-ipa
+          - qcom,msm8996-ipa
           - qcom,msm8998-ipa
           - qcom,sc7180-ipa
           - qcom,sc7280-ipa
@@ -64,12 +66,16 @@ properties:
           - const: qcom,sm8550-ipa
 
   reg:
+    minItems: 2
+    maxItems: 3
     items:
       - description: IPA registers
       - description: IPA shared memory
-      - description: GSI registers
+      - description: GSI registers (not present on IPA v2.x)
 
   reg-names:
+    minItems: 2
+    maxItems: 3
     items:
       - const: ipa-reg
       - const: ipa-shared
@@ -86,16 +92,22 @@ properties:
     const: core
 
   interrupts:
+    minItems: 2
+    maxItems: 4
     items:
       - description: IPA interrupt (hardware IRQ)
-      - description: GSI interrupt (hardware IRQ)
+      - description: GSI or BAM DMA interrupt (hardware IRQ)
       - description: Modem clock query interrupt (smp2p interrupt)
       - description: Modem setup ready interrupt (smp2p interrupt)
 
   interrupt-names:
+    minItems: 2
+    maxItems: 4
     items:
       - const: ipa
-      - const: gsi
+      - enum:
+          - gsi
+          - dma
       - const: ipa-clock-query
       - const: ipa-setup-ready
 
@@ -196,9 +208,30 @@ required:
   - clocks
   - interrupts
   - interconnects
-  - qcom,smem-states
 
 allOf:
+  # IPA v2.x has no GSI and no SMP2P interrupts
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8953-ipa
+              - qcom,msm8996-ipa
+    then:
+      properties:
+        reg:
+          maxItems: 2
+        interrupts:
+          maxItems: 2
+        interrupt-names:
+          items:
+            - const: ipa
+            - const: dma
+    else:
+      required:
+        - qcom,smem-states
+
   # If qcom,gsi-loader is present, modem-init must not be present
   - if:
       required:

-- 
2.56.1

