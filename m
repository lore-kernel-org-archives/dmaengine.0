Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229397;
	b=XKpQHzAUhDzbVdPPWwKpnXQUAgkgphfUfMxrsu/EoC2chrMjImdGJWQe6ncbnwHmvPVO
	 cc8JjfGWz8kev55Gf+Zj4mEscVOwsH7j0gFOb7qVcpG3Fpkehuxe4z4DI5d8zO7khqwYq
	 AKXzbNqbOaOQstqNr3gyojACFZzhpRXpFzEqIF/GIZbQCkFGQ/SpUSNqkK50kv2Wq3UqF
	 n4rbM+NgZpuTyvyquQik7WCEnF51w1sHDRp1FAEgJM9jMmqCq7H3kLKYpAcobUyxZG3ip
	 SmAbQgsx0/EzmiEWwrP+6AjdqHx937xShFtqX7HRycJd2kJqe85qRBB8pi6T6MWPeBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
	b=CnucMfcmwCuvmkIcQTPlf6DVB3o2qCAS4EBvxBUT8kt46s+OQmgp3ci1qf6T8gGl7yNm
	 06qJy8UTA0udLgXAQQ+Sv6LWplF5fOuwEU7I0wOSDWRYqlgWK+hjuX2BCyY/ezv6zI4JK
	 lsKZk28t7n9p7Yn+GeYx2cCA+/MQzwGgR8z4K07YTOo9DXq8mZNGh2VqZqGl+9I6QBoTT
	 AuremhLuHdL1Pa9iVn82ha6M1Ai98k89A2+fQQYWw4JWMCW+ki9+2wU8y46k5f2XPt63H
	 nJiE5DDlDMZ3IbenwUtNdF/hLxoDBGh+DQMXgvo+lFGm8Ug7RalCKa5z69BHsrNt+kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qfdF4b9k;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65491606A329
	for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 06:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65491606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qfdF4b9k
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f020d0169eso14598705ad.0
        for <dmaengine@vger.kernel.org>; Sun, 13 Dec 2026 22:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797229397; x=1797834197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
        b=qfdF4b9kfMNfcB1CdC3THUJW0xUd93IjQ86ZAmy/HXh2ynC43RNKb+bq6ikOFuIj3g
         iUdBhYrO8qlJbLXwJzqIB5OkWJnH/eblqDMpS1ZC02SO9jYBWLyTofa5CtiNhHKF/IIs
         NoIeqzwZv+zh/i/dgxuVlgPLx3tqfV4i3jQkvKO3vROykS0mH4nco6KeA9WauxfX0ao+
         a+ds9vU+eLPDG4cmR8SjA2T+CruL3dJyBd5IV2ZTvIX/5AO22BElPTKWI6GtyqqNNon7
         aCY1/o4RJ3tJ3BfkUJj8bk9GCwvKLMrGzhW1WbSQVXdehuWbIDWSbj9HtYGQMxlmjHCh
         Ch9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229397; x=1797834197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
        b=pYmS5wqpIuY0rssRdjaFPftD2WrYvkUfce5FmVxQqJZEy3ATJq6nncaGajfvd0QTSG
         wOQAR7dE4YwWMkSIW8uA/Cu48450Ab8LfA1e96sNcYBPhgAT/W5artd6A7mnL+2Y369n
         nQVQgDJXv5Ox9UC+9SKhSLOfpGd+4TgNRyJU7cTFa7EDxcAWxUkR5nDYf0b3LC4msJV7
         Q9Jr70m5MwNP2gu0Cj8mBSK13QTDPSmmNs32X43PVxmYZVwcVgHDmCEOSvGTWYPNXQ+6
         tltxa7nTWLqqr2tcVRg8NJL3hRrkjhODC6HE7Bglad+m1Z1PnZ6Xxlx0HL1ZJY/UjwQp
         3BYQ==
X-Forwarded-Encrypted: i=1; AL+hErGnX3uOGJrzPdRdLNPBYS5Z0zAvluBhKbJ7X/A4rHypjqqQVqV6rzlU8KwCV1ISt0a5fBxKoCrNzg4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jF0NQd3Gzad2vh3uJNdy9uINuCjzlepDOFme80FSxOILux/b6
	F8VsDbRE3yQVsPeaFEl6vW08Y7ob8SHApORNUlPMUSNmsgfYPaMxO/z1
X-Gm-Gg: AZFdTZf5ZIXz2SO8i40R9IsYKD0Fd0NS4eq91uJf0alK+cmpeLStoQRVo3vape6D/Ex
	2a+EAFhudjy1xXaMd6SmxEdJZ+BMoVdhf48oPk4WBTSUrmMkj4lGH1Y2Q5fcTIKYweqYlPeIfKI
	XyP1Cn7p84sgCdfBw5nVRVeAb/tHZh5ppNyVrQhWm2ik1khOA6eaF9zuG72aBJEXG2Ro5HS4oX8
	Xz79bQKY7FJuZ6re/TUoeOtjz31iQQfyMoFPGKwf2YbnlK9Rv/x91oUpOfWWuNgKWPzyrW1FAS1
	ryvgE3/mabjQ4mpH0Ze2aWZHQ8NSdGyVdynwjtym6ghk8Ix72rJZ1dj/rQJqXz3cv01Z3JWKBZS
	h9ga05snkDyL6vXZ/fDtBBwvc3NURoq62bhj4+E+1HOEsY5/XYbmHIx4xkuhmu/m1Ep5qcIiVBL
	VJSAbZRUcAmUNotfmr1OS03+Om2Y6ng8OVaXNG0ZD4pvVaRKKztbXMR/mT1gi8RxRICvmT6UgWx
	4Cai9cTKD5V0ZmdULxjSIAULqByPPyZzY/2UH35Q230LfOgjQ4yCWJYSv9FdneONI2FkMFjU/G/
	dLPepBrgrCPW7O77enFhIsG3g0kDapR3g6494znvYq9+EZUXhFZ+BgeU3jSZ9UlJTAlGAIRAvtC
	ZI+4pLAh8mePW/NU=
X-Received: by 2002:a17:902:ccc8:b0:2e9:5c55:c46a with SMTP id d9443c01a7336-2f4a91f3325mr39065315ad.7.1797229396655;
        Sun, 13 Dec 2026 22:23:16 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9586bsm32261725ad.56.2026.12.13.22.23.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:23:16 -0800 (PST)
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
Subject: [PATCH v5 1/2] dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
Date: Mon, 14 Dec 2026 14:23:05 +0800
Message-Id: <20261214062306.1936887-2-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214062306.1936887-1-shanchun1218@gmail.com>
References: <20261214062306.1936887-1-shanchun1218@gmail.com>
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

