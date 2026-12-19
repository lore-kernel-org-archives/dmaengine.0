Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679990;
	b=yecIZNeiHY74WTZ3Qu36NZSR5GDIhLGLlOdk/2zNoFzubXaY0KSy6KQUI5PtxNmq1XIm
	 XflLC/FST3FHy2CkCgqeqy6EiZ6DqWc1GR4mCKGcgu0+e3V1Xqhf0T4sob/01oEWMVknT
	 0J3nRHWst5nmbVD2Lis1jeGHfMCUNmX3tV5eDuuIdfRMrU37uXCSBv9oCTrwu2G4rO+0Q
	 0168wdY7NkgUrRZ/jpPI0QuCC66KbO/6aophobthIDqx6TOe81lEze9yhWOC8Ynaf4p0s
	 bh4k9+DHQj94BM95Ek2CcH54YAAmxIhO0SRpwmDQhXwO6wBfFAtsEJYibVpz+0yz7qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679990;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c226Tb8ifiTBADnxt81QTD66QiMtZn5bALlvkvSCx/8=;
	b=UoHk2E1Dd4nLwq+gEMKWQ/PUS+rI+zpiUJ/xfDAak6F4uPwnCZc/C/0YUmB4IOgfOUHm
	 aSXKbQh/DHl3zn3Z87Xf8XT7nY/3FY/9Qb+/JanBvf9rq3GMgYKEjLXeFoAFiOp1AHb7a
	 QRj9OPvMfs89oAWl6pBdKn1Bf9KqHhVkb4j2sJncdVC8aAj7w20x35WJySFqbbiB6isOm
	 0u9ZU0nq7VILnTgwWUMLktI6iZau9evlBZqQjXSoiFWR016NDp3aZkGnJyk7S3qR+gPYZ
	 cDdAMzCnerPgGRoDjAdFTY/F0XkL4P2Ra8sok/AxwiDECbockeIoP64INWvVTXuIv1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b="BcU46s/G";
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E29606A339;
	Sat, 19 Dec 2026 11:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48E29606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=BcU46s/G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680108;
	bh=c226Tb8ifiTBADnxt81QTD66QiMtZn5bALlvkvSCx/8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=BcU46s/GEbRxCSml54awHqnn2YhTkJ/UDRQfDMiShBrYgw0wMgeo64uFCIm8cR07t
	 3Jgyle6M0jiPvMwgSlPh/MCg9uYjIwQET6VpRSKtX/+uaSr7dO6HHL73DTBcdfE1vs
	 MQOAYHzzbzxTCJZ9FDIvMqAXuAuBJHKEewvmr/bM7cZ9z9E3MxhwqNE1b4ldvDbpHy
	 SsasBItRC5EZrcHCjSkO0Tm/EiHytqet5ZiMfF+hmQX/zAbpPMv/KBHv3xUdBrZLEQ
	 Ess5FxJyMX8fSzh+sqwbBQcfp75kAuqonIrjk878DQw2SR/C9E0UOUqC3hWZ2TYgXf
	 7Wge2aIusYTJw==
From: Jelly Jia <Jelly.Jia@cixtech.com>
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
	jelly.jia@cixtech.com,
	joakim.zhang@cixtech.com
Subject: [PATCH v9 14/15] dt-bindings: dma: arm,dma-350: Describe the CIX Sky1 integration
Date: Sat, 19 Dec 2026 19:31:11 +0800
Message-ID: <20261219113112.2900649-15-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
References: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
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
index 429f682f15d812632543f74d02a77b2a4a10d5c6..eab3b31aeba7bd7ba62eecde47ddf916d4927d1e 100644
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

