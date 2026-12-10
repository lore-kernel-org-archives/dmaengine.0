Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861035;
	b=v2SLwlHYkFd6krOLdSrH+WBYXGiTOjiqpqIy0H7M9CZOJBtXTxcwhPh3BYI/tbcWdwLA
	 /MFNdmHgmupIM+0798CcER2HPnV2y9n1O0LvAbtQ51TQKeKW9/UD6iVmYFtIp4eOJX7OV
	 vBG/O2X7eLVqjruVaBsQKtGg28lioAHdk9hjJll/v/43QhbSWbVZSWvbxc+2RLJU9fHnF
	 fiA1cr9OxTRpNdenWBrbG6O5vFf0yRvQaGRpTUCYkMsTLjBJ4DxT1DSv2/O7jAtNTN7dB
	 SCMhVuAoOlQPuewx4TsQBSADzlQ54AdQOTXkjnTBntHWecNCrHzkrW2iUV+ysLj8PLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
	b=QC+hDFZ0tHH5TjuOkYZJwwExF1hbRaJ6buUoxHPyHtB9sbtd5stgylbb5C1piQIOwhwS
	 I6KFfBXq1hIwrQRE4ZxFYx+7ReEm+fCxw/zum0ocaJ5bHswpwN4YyGSPsMWYEdZcq6mv/
	 jUKIgZKyao0KM3/8erMlvhJRq1/TUqQG45md3FjdAknccSx2Lc1TO8OSQzrpw7FGPCRZ6
	 nyQLxyV1MUhtIvDapoPrHNFeiIgjg9qfQUs/8NMf62UfyVUXnusqcPN7DB5i2PnXTa7TM
	 fZIvwBxCwXX1T1nBji941eVNqEa0QQbn5ONJKGnwTEsJzSAfqho85izYAb7Xm8g/zKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwB9EIXo;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EB8606A323
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 00:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85EB8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwB9EIXo
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b6b22be970so29864b3a.1
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 16:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861034; x=1797465834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
        b=nwB9EIXoEQ8h0Du5by2YkuymWkFCgt6RHK7Z0H2bATtHAej6Pp0g6MSSGqluKtBtiY
         Trfwzysij63Bgi7g5uUBlOQVcj9yk9des6tFKBLFakSFPty/uTvehyVuIvJKdjnIm2sA
         qJuJ+LY+O9BHfQs/oyahk8T0dLEa+wXnCrcJWGanyhZO+fLL/oI6HIodvtV16XzVo+l4
         7ZYfHpO18vbpNhBM16Ovdd5ShuQzPMoQKoM0mPV/qTMxMEiITprCfJ5NeUziIKAu+TvB
         E1p+nkzW4hXh6nMEE5nh1lIqSsjME49sueC7nw0MrzlmsCr4iHAHfzLNUbAqcVH9pZrg
         oHSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861034; x=1797465834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
        b=dnnxmbAlY++skQQDwS8sJusLVdnK+shuJBe9e/E4Z9vSv8i7MDDLIicuYynR3lcpaF
         Zm3L+InW42TAdSoR7L40nMCo8Rbrkh+2LJX94ftlB2YkZj92tico4E/HVZAQk88WZOsM
         bO1awJho8ZKB0KIaePwysN0OOX2gVeOCgzf2+t4G7Z+pCna7ZJXYezPjjtI0ppcqN7v9
         LMLZHFUea38osTAmkubZXixPo5KxvCliEy4LRDmnBVBh+UPhDmyy/FqFoDS655cSxhqL
         LLzkfAtcaX+JU0QhQyDIAsOjPBgyVqfRRjb00YHsF/s0JZlnhasXTbRUsJ/YxPDjCSo7
         2PAQ==
X-Forwarded-Encrypted: i=1; AL+hErE26LY3bdJLuH2esoXUKVJuT5KM+KAAj06PLi8yC3LrcxutOKWA+mX2zyZvnznqxxr3kaGsw+QvoE8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5ZvPGHEoJLEd2sWf6m4TMt40XuAi+CIQTFArBl8YXHmJDZR7F
	YeH5MEzyXDYwkraWMLT6ijj/XYaQbz5ZajWC6yTMxIqQ3TPt7yVEyva9
X-Gm-Gg: AZFdTZfBMRKvcsEg6Ilm6uICvVZ7UZfbvnVAPYGPXp+aCFgmHL0ZY+Z96RKq0+KkHCI
	w8J6Sm1TcqqXizKq3nXL3EsHH3lBdX1tbE37JfmeaCCWb/CtMamcnjXYS14/4L74t4OW7GUxOuo
	gHsCsKtvcRXvwCFt9j2fedq8/OFX2nenFyxBgSs83kmgG8ozeBoyt8NchuivP+0ATHI+03icRLc
	BhRM+LVWTvHplOXHC8lCBmp5B2NP33n0ANt8gzk5wryP5wu6D1Xc7JEfnO9HV0PVN9EvK4k7uT3
	2bJj0Cx6a5ZbjWgIwE3dMsO2BIRwY2sC3cNJoZ1Ll2sf5WAkXFhiB/U8cxINPEAxnTXxw9qP1Rd
	GJ8qcQTE7cdnOVORi4i+vr3oBCuFRXLEQuVAbqJdjHt5j9+r/N2hybPjiVa4OFJO0Eiq+0Getgs
	tPM+WCCq+puJuwFCcPw18jqQsyjOQGSfgXkk3B39q3Aqk2X9Gqa1gLtFSfxZzotZ4a5on1+7NiM
	/e8jw+1PM1lCBZHcJcA1Z+5UVZuF1zKSdi+6OPr1cnog1FMablunhedypvWEyP44tjlBziJUrHf
	047XYTw3FKG9YczBCHH0/EpUeTeLI+8mszZn1hBx5G1wlsY383vBRT8ED+ej8Zbx5I9qXxNYnwn
	7L0KsARVGDwY9/ck=
X-Received: by 2002:a05:6a00:94d3:b0:8e3:ff18:ccb7 with SMTP id d2e1a72fcca58-8e5003a2f40mr5136314b3a.51.1796861033712;
        Wed, 09 Dec 2026 16:03:53 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e63e9cb7ecsm845569b3a.57.2026.12.09.16.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:03:53 -0800 (PST)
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
	linux-hardening@vger.kernel.org
Cc: Shan-Chun Hung <shanchun1218@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v4 1/2] dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
Date: Thu, 10 Dec 2026 08:03:41 +0800
Message-Id: <20261210000342.1841100-2-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210000342.1841100-1-shanchun1218@gmail.com>
References: <20261210000342.1841100-1-shanchun1218@gmail.com>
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
index 000000000000..d05971662a5d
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
+            interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+            clocks = <&clk PDMA0_GATE>;
+            resets = <&sys MA35D1_RESET_PDMA0>;
+            #dma-cells = <2>;
+        };
+    };
+
+...
-- 
2.25.1

