Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403865;
	b=y6UgqtMDBa0pesWxRWnA+j8JFSOnZWTtpXg0AS1BvSnOalxYf9wTSaN416XaS4rw/ah6
	 Ti8oAYXefPmXis3qMTlKxsQflF2Th1OEJDMrjoWYEfM0AqWkoCGKckd53zGKnfTv13KYF
	 Kl6lJpur1N1avTvvOx54uCbghlD2hYBiYOy9Qz7ClagAaoLnk0ojVV75Hg+6gEjrRTv2j
	 Blo2rSy72F74f2ZvLHNDoBwmXjf9s8qgPIZ5rGWDajcKM5pXfqBTuQ1Vc4gnnz1NSz8Sd
	 A3+iOAfw/PBErTgKz4SZ+2V2LfixqYr5M2S+MwAyjsKeMjadqWPqGqGrdHP5cAvaYOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
	b=3b1fVnL9wKFFiGSDfsKDn/qODsuWYkjsWp9oHnqlX3uzRNNXR9pY+UX+PPxIELMZ9eaS
	 tl2B2EWxhAUFP0W5QIaXI/r/EjCCJ8dUHP8WtSRQWnocYeWTN6grjrWyyS5jrP0KwvDVL
	 T6Zn4LdSeuxHxaB6cg+OWfkBUr4iJb9QYfPCesBSoop10Hg58vW4sn9AbU197XVdYcZfb
	 os6qrWnz/KrL4P7sPAZvXrGINKT06cfmSs1ckeQMTuKg7ZFYPEFqdlI2vwkqcXwA2zzM4
	 /VbRpIM/UA8+Ta/TNXFAQGR+8YfTuyI4BGJ3CyJiAUD/UA47v+YE4++OpseFbz+6VeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3ZrZZHK;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B74606A329
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 06:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59B74606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3ZrZZHK
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so822224a91.1
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 22:51:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403865; x=1798008665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
        b=u3ZrZZHKFn+X2YjWTq5LJZHRGkhb7imZFdkGSwD+fCbsyjNaSY0gXdhJElOKd2uoA5
         VaRE4N2/hccXDFnKXprwD7jA1HUspvdcZgd9HN4IcWYFi7SxBFk4+HEfoaAUePKZc1RR
         lMY1ljo21Nsjp7Svnunqve6etPVj3wcXvjyx9T/7r2Fe8Q+GXj1o2cEvztQm+B7oxLDu
         sPJ0rO9Rz6yCZAL8Uu5W81OSvdBDJ10i6DNyMq8rHf5grmB+V8kSxnpue5kikncc9mvJ
         k6ofJxYHY4zU1m2/90qicX2SVVYmtzwMlnjCJTj60t6POXOkGYFqX7noYUVMwkQ/0ZwE
         /bVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403865; x=1798008665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
        b=KDsoXpOmlStH1tKHf7izsfW9LBDFQQ8kQsZ4H9TcgAoQtwy848XFX4ENx1UgEg68oD
         JdIBPZqqbHtPqBsJh/N+7G2DSvoj3IVBmxeYhdgnNGVMn2Cz4MtfbYGLTK5fPM+ZA8PN
         gArCZPHyL2YJ1lgkQ57GjwwyEVaJX15/UZRUNZXfRyLIcRiZq0OizomPEGzK/a7QksEA
         62xAX2C0wF5fbds1gtwPEyIYS22x/Vf0otWoIDsAggU80DM2ZEYFEar24AYd538nrEpX
         1t2WO58xEqeO4uJJ0KGTDBDZywL5tIcQL9+9Ovpl00rzlL2jQKK3Eoeq3dp70ucFtliz
         rRcw==
X-Forwarded-Encrypted: i=1; AL+hErGWMwoi8jlSNJawJ+KuuzkgRWFJLyIxyknuwP+YYOGjI4uoGnZHrnzxfcVe5FzRFEAw+3+U3cABShU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAkzx/BrMG/aOtIQIZ9TtKqfTKXS1FBq4OjaumhEVJUrzCOid4
	qZOGc+fiCs+UZ2itZzjqEtspsUU9r/eJuIA0mYH5WyoxcKKz6yjz1Gey
X-Gm-Gg: AZFdTZcrVOon7x6lHLRRnZtzFi1v+MtSNyrHPsVDSj+WrrmtjFASRD7k+ZNilyJBu4n
	nlAuE3nX8DetQTTunwMnkeQbfBkmH/5Qzfp/FvZbvdlkFU0JegQMmQsWYduCvgT7SlIXq8OYh3S
	zY9iDKxzV3qSTx7VP2Y0m4NxdgQ6xRZkewY2znoIZBgPPH445c8VUM2EcEcax74YpyBdoAMdxI7
	b2zpjADHdBfaIzJoD/AXbRs6+fPFgOXBnNBQUYEyEWSAbTDzet/2Qt6/oWGV3jDIYAMdtRTh+x+
	Dd04lP1eteQga1G9sE1vyU3o5BwfM+vxk1kPShg7njRymI6zp7o2KVDSamCBt8b/TcUAk3kNs3c
	ostfU9sgqRih1bjJ5qBjpr5mQ0Fl1i+djky5QxayzSqyWUv4B1Z/fo8VusHJc5rrLFzBVQ0rYU/
	BT4Q3t+9SpIX0h1JTxVhlHPNOAUGHFMPADNdUYD34GgHO6J3EEMGml3gdWrYCQUm3H9hqnWh/tQ
	92pstBFD50wDJpQVpNBnWukyi1tKmUxTMxpjNO2kH/7jQUG6ArZA/vcCInInB/p4FxidAq1acfI
	kK95chCrUBpAbP2rvTkJQ9MDXD61eetRWm1xe8ZqrrEKBPckteftlsDeQqj19t6gUTbGb8EgVmg
	2oQdRAkXu/4wNRphmk0WHtJKxcc6fwCE9pczw
X-Received: by 2002:a17:90a:d342:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b946078850mr1161764a91.24.1797403863506;
        Tue, 15 Dec 2026 22:51:03 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm33339885ad.45.2026.12.15.22.51.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:51:03 -0800 (PST)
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
Subject: [PATCH v6 1/2] dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
Date: Wed, 16 Dec 2026 14:50:48 +0800
Message-Id: <20261216065049.2006988-2-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261216065049.2006988-1-shanchun1218@gmail.com>
References: <20261216065049.2006988-1-shanchun1218@gmail.com>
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

