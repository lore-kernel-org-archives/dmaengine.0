Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011277;
	b=fISGaforDDCCgup0TK1cvZUIdE5JdeZuG4/N3Bg3/gvwlb8CdVX9vhdP5h7jeu8V5TO0
	 opM/i9ZvJBlTX8u2nzHLAXk+G/MbiqzhWwRRX1ulPF3e9EA/KkJ1MGvDdTvnpC6iQ2IFN
	 bUuWZGsbEHakKy0RKM9+1p9mZ7ZMcHMybSg97nss8hkuUTuz2N04XDgXyTkAoCxmSscja
	 kuF8XzhD/a7MjQxcy+n0HaAXdh6+J1/QSWczk/lG9XFEPoW2tkZT3ofSi7mscIOhR075Y
	 TJ8FeNkpGYdD0Uyg8+gZdwBVUaIunz6AdAu8SNbptR6frAdbuqBpjX8AbwB6/5zJwyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
	b=AhH/JNyOYbNDDeCYa3RjfBpg4sHWw2OKdRjszqwXg69yXx1cqtJAMxyR5TjFrVwBJY+8
	 dypcFbZiLxo0FnbO1QNcxHfc2BPIlHFsOCRHhGoiTuRG3q+X4/RUGfPOdat/dLtn/00Dc
	 hOXvgdZh34t2k2dYYznMuEcc6JaKQLDQYXdwBDtaE67bji9uUZdy6nST64o5CNZyv6xBc
	 H4bqb0kqDArBsUgNNL0qWyUawRQkpGbumD5ahpFZvQuJa3gL01aMRVOwY7RcpIL2efGTq
	 VOx55rEfF1AIFLe2wp2KFxZiYC05v4d6Q6gD7pf+k2LzI5e4HgMHsYf9puzHFgUC7/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fYheuPpu;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24203606A33F
	for <dmaengine@vger.kernel.org>; Wed, 23 Dec 2026 07:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24203606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fYheuPpu
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1036059b3a.0
        for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 23:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798011276; x=1798616076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
        b=fYheuPpuxQCEoBYl3qSJv0Kj7uif84BaaHc3hM64rij/J5nxtVZhCP2rqHLhxjQqEc
         ROl4g00Cvkyjsc3vSBoIU5RPZk/n7YULFXYieqakT8q6bo5SJDNGp/6m3ynsz3cAOXn9
         1XZWdF7ie2Cv4ElFNy+uBLHmdKXiV+Hn1wp9jb1SRb10IotqYnNGMR/cCkIXIDz1wmWs
         Q+H2InYSlmSIDucA3JIL532Sr8+eviaDMLLCunJe1paYZ9zf8pebbzkF7TxMAI6JVp/2
         z4H51SbB6xm9E/lotgVmNw6f4Mt2XJRNQv8rzAnr5t1HWrs42Wrpa4DWU05L+QrhAeKN
         nNSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798011276; x=1798616076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
        b=J9v4M+pEL97poP/ABc+KaZBm0xWz3nkXKsgabPd7AYQIGujBw/d5f0lzoaPZQ8sV8F
         zsihJV4kvcjCQ55nutbQgJ3t/YrVbUaI7x7uX+qtQ/f0vM4TGQUrztbw/CoTWUVn8GW6
         Jjynq+NnHqI60RzjkVpBLjS45+vio7h7QeAon+LXu2tRfXKt2QdCZPX4at+ZmWjHKAn1
         DJPOaf3oC3QxDmrh/zrZKBSfxHgCSJPpVDf71a1PoyhA13sepwHvwMPTOPqHuX0mApa+
         QiUfDmuBSe18qpjL8Vs+m7aJ6PwPLNS8Qph/hyY1pP3fRdouONK2Ug0mEBo0So9IqnX3
         kuDw==
X-Forwarded-Encrypted: i=1; AL+hErF60FVvBYEQkzaAHHt/p2R5LVr3EjHBSK5oCxOC7ohlQUqv+u2jVMlDfLPLcTBaT/C4LLO696gli1o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWdxhg3w4MfnDr0NE0HzD/e04I3BTZcb/g2nTqzh9/2GPfosNb
	CY9r2prou6H0TamwD8xPrNQkpSmbscfNkqV/vrb5meMs5BUTbKWC+jDD
X-Gm-Gg: AZFdTZdj2FMzOTSkHvgmzQjy5M1Z+8AuqelJ6xr7zrT9eCiF/ZQwLNU+cEvuS0gZf90
	5FaZYmvuQ9bt481sONHTbOOymjEOP6pykrFRNpyUBA0sRkt2ikIaO2a1OrRa8Raye5HmXS7kg2G
	F/ONJXNGwniVopm3eIXnam42XKGExQVeu+UVNePZVzb/38rAhpT7sCflyBTBimugupNCilzZ5V3
	gF0Jo9bM1IUzX7uIHzxeOkoW8RJ/pVWzFgh3a9aVlFgX+mK+rA7fXe8TZV3XyAHYg+aveqwfyjB
	IuP8Br5gO+sQvfp6Mfm48JAl+5rhK6B98yrkmCqbgLI75wtribiJkNkeZyxN/HFTyFMny1QLPSX
	NFVRXNR/3V1TRo4FSqpWxn9vh4Np/Z3lOvofX1QLDDu+zma+jO9GXvvmKRufp2sr6BaZd5CVVWm
	GutTMqMJjW/CwZTWrKfhMKmZ5GybRqG0cLPICyA0ZAiClsuWett7k3nyCYklbmIgnh3w8ZtenHD
	TBWCQeQhh7qPnjV5MyIpTDKVJluSbhVxBZ1fUD33yIo81/U1Fa4T0VbGYU9KL9evuKBD/peij5E
	8LD2Fm97LsyxdrZhUQ0dFJDiCwfvJGejYktUxMFUt+SZJdzRmlQptGm57EMJ2Z63SlSpYfbH9BU
	XWyIpuK2+QnCrKHw++HrNkGW9Y3aWRl3QO4mGvbnbDH/GvJ6GViTOChh+xg==
X-Received: by 2002:a05:6a00:1882:b0:8f2:3854:ccd7 with SMTP id d2e1a72fcca58-8f274dc0437mr4223632b3a.54.1798011276336;
        Tue, 22 Dec 2026 23:34:36 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8b5sm10174763b3a.9.2026.12.22.23.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:34:35 -0800 (PST)
From: Shan-Chun Hung <shanchun1218@gmail.com>
To: ychuang3@nuvoton.com,
	schung@nuvoton.com,
	vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	kees@kernel.org,
	gustavoars@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Markus.Elfring@web.de
Cc: Shan-Chun Hung <shanchun1218@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v7 1/2] dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
Date: Wed, 23 Dec 2026 15:34:26 +0800
Message-Id: <20261223073427.4053504-2-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223073427.4053504-1-shanchun1218@gmail.com>
References: <20261223073427.4053504-1-shanchun1218@gmail.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add binding for Nuvoton MA35D1 PDMA controller.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Shan-Chun Hung <shanchun1218@gmail.com>
---
 .../bindings/dma/nuvoton,ma35d1-pdma.yaml     | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml

diff --git a/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml b/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
new file mode 100644
index 000000000000..eff843a0dea4
--- /dev/null
+++ b/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/dma/nuvoton,ma35d1-pdma.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nuvoton MA35D1 PDMA controller
+
+description:
+  The MA35D1 SoC has four Peripheral DMA (PDMA) controllers. Each controller
+  has 10 channels and performs memory-to-memory, memory-to-peripheral and
+  peripheral-to-memory transfers.
+
+maintainers:
+  - Shan-Chun Hung <shanchun1218@gmail.com>
+
+allOf:
+  - $ref: dma-controller.yaml#
+
+properties:
+  compatible:
+    const: nuvoton,ma35d1-pdma
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  "#dma-cells":
+    const: 2
+    description:
+      The first cell is the PDMA channel number. The second cell is the
+      peripheral request source number, as listed in the reference manual.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - "#dma-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/nuvoton,ma35d1-clk.h>
+    #include <dt-bindings/reset/nuvoton,ma35d1-reset.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        dma-controller@40080000 {
+            compatible = "nuvoton,ma35d1-pdma";
+            reg = <0x0 0x40080000 0x0 0x2000>;
+            clocks = <&clk PDMA0_GATE>;
+            interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+            resets = <&sys MA35D1_RESET_PDMA0>;
+            #dma-cells = <2>;
+        };
+    };
+
+...
-- 
2.25.1

