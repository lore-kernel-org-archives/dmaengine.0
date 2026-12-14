Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245818;
	b=N8TqXHJ9x5z0IITirN0S4YkIMNF/6SCIgEoDX7MQSHJUpPeI/Fr5Cz+KAg33/refrrJ3
	 pC6+VvqB9BdsasFjUsRSU1XtKaIIo7i4xovE6rSypu3fKg8qgUVFnscCmTjeYXkgLLp1n
	 GJT6WvY0ieveuL+IsDbVWhyUfsJtpsXy3KS945iat4Z5g436F/NVxCPDlqnPC+PIrY4Px
	 B07lxiX76vohdD8jUIVmYN3iijfKBcdKhUuh2j6kVk0uHZlynINQm5oXPoBZmMNxTL4ha
	 ESWf1Lwp8+X62ehH8uQ3kg5xYedKutSxErrBP2JuUt9fR750MJG3VJ7qDh09FGjFnuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245818;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UPi3PkNnwuYQS0bf2NTmTkDlviGMEkspZHbkjH2FkxY=;
	b=M5duIo6RlkC+lAzGBzDo11MxP5q3IjICIBWTunRnzitElkBF5DQj8zYlpoxWDW3jPzDe
	 yXS81OESVWM/VZAuiFOKg4Hx/95qX3m15aqX3gCA4wRYy7Ki+BIfcj7wFazcxJ6keQmzX
	 10ex7y8bec0eKeOF2IbYyOGf3aN36jY2w5gAOj/kesc9fQ/6/MUy9csLazBeZyOVOgcRd
	 rUi9xvV4S9FgTi1mTYv0C8NZHcE040uxsNOliyPUU8vfTtWOoE6zXMJFjdW4IF+w93Q/B
	 sLxUFZBeHeBEJWHb9YONFqCtu4qx/7Ci/NweSYD+tPsU0VPQfP7NrF5hnTWMVoS+mAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b="L+/5j/48";
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C9560A3809;
	Mon, 14 Dec 2026 10:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1C9560A3809
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=L+/5j/48
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245931;
	bh=UPi3PkNnwuYQS0bf2NTmTkDlviGMEkspZHbkjH2FkxY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=L+/5j/48uVyOSbXbMVWjZQAPnIuIajSlKrKHQeIXa5T2miJsIdI7eguZHbUrpt9N5
	 6mvij3HuQv0s4nFS4LfyOZ9j1HKU7/1f2iQa8MVcTslTch9DY+fdZIVVvaAx6lkRVW
	 84QW4xqSXepMvkMrDNaHQciT1ykUbm6vBm88LGDi17LJfNscXLICa7rv/8xw3OS5zO
	 +9A4x7JXVt5jPwrN+DkQtDPuLhYDo13IAYDcd3+s0kT3gckw41pjS7hFmO6Nylo9sq
	 u4qZjKLCnGgnqzVeh/wsf1zUeqVEc8Klrxe4suYzQ8UjTagKgapMDVdELjRCXPaSz/
	 c0EN+eqLjVMVw==
From: Jelly Jia <jelly.jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jelly.jia@cixtech.com
Subject: [PATCH v8 14/15] dt-bindings: dma: arm,dma-350: Describe the CIX Sky1 integration
Date: Mon, 14 Dec 2026 18:56:31 +0800
Message-ID: <20261214105632.1938335-15-jelly.jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214105632.1938335-1-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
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

From: Jelly Jia <Jelly.Jia@cixtech.com>

DMA-350 integrations may gate the controller with a bus clock or hold it
in reset. Describe these standard resources on the DMA controller node.

Add the CIX Sky1 compatible with an arm,dma-350 fallback. Sky1 requires
a bus clock for both its FCH and AUDSS instances, while only the AUDSS
instance provides a reset. Require clocks for the Sky1 compatible and
keep resets optional.

Both resources remain optional for the generic compatible alone, so
existing device trees remain valid.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 .../devicetree/bindings/dma/arm,dma-350.yaml  | 30 ++++++++++++++++---
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/dma/arm,dma-350.yaml b/Documentation/devicetree/bindings/dma/arm,dma-350.yaml
index 429f682f15d8..eab3b31aeba7 100644
--- a/Documentation/devicetree/bindings/dma/arm,dma-350.yaml
+++ b/Documentation/devicetree/bindings/dma/arm,dma-350.yaml
@@ -9,12 +9,13 @@ title: Arm CoreLink DMA-350 Controller
 maintainers:
   - Robin Murphy <robin.murphy@arm.com>
 
-allOf:
-  - $ref: dma-controller.yaml#
-
 properties:
   compatible:
-    const: arm,dma-350
+    oneOf:
+      - const: arm,dma-350
+      - items:
+          - const: cix,sky1-dma350
+          - const: arm,dma-350
 
   reg:
     items:
@@ -36,9 +37,30 @@ properties:
     const: 1
     description: The cell is the trigger input number
 
+  clocks:
+    maxItems: 1
+    description:
+      Bus clock, where the integration gates the controller clock.
+
+  resets:
+    maxItems: 1
+    description:
+      Optional reset line, where the integration exposes one.
+
 required:
   - compatible
   - reg
   - interrupts
 
+allOf:
+  - $ref: dma-controller.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: cix,sky1-dma350
+    then:
+      required:
+        - clocks
+
 unevaluatedProperties: false
-- 
2.54.0

