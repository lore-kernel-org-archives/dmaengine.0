Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937980;
	b=sLfdSsHixRXpIxuedxnA/1/0Iav0v9JTXxDvosPoAC7LvEZcbcnbaGQrLuAPncuDrTn9
	 vsXmdKbDLP/VcdACaRQO6qJBJbNDjJ2hfbRYn4jtah0mCz4GPbMvkW/IY+BaO+r/opdGl
	 k/hR2GGTDMdINEfYfT0G1TJxrzHkVFThD0GpeHJWqY5L3lcS0Fs81sdRMkv8eQ4cqOeGk
	 N5ntD3CQkBNE7xVPDB1r+CjlyllhZEAqI/qi89Jqj7UUDTcnetvBCAKm/X4WE5Y/Iuq/S
	 cX6178ZWeeNcEojtJQbFODz066LzQSEKw+y29O4f8kXgyF+Kux42EU85JN3ngD8TCLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937980;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ezbeHhLB4w8/rI7FysbLmoIOfGq5LOTC5+ZE1Cqi5jw=;
	b=0m9D3eqAopaXxT7RwW7MvZBPUkOp0qXESQqVzseJ84XRBtk9U4idOnEvqsjwzZDpTYcw
	 qADzHuLCCOs+KiH6TCUZ+xENTozwg+Vf6Qe2CUaRWzw1779U64K+6Thh1whmh7H484L5+
	 6o99nzEXeQr9dArLtdbk0YYIZqZDlA9hrhtZepcclbj+QP37NUMnqb43XgBWbhbPIPnNs
	 iTa2BhylVrsNKcWSARwUwEj7kMBZtw6ipGNRHFkJ75wcZvp/wWvhc1AhECXh9BVRgYJlJ
	 RupNp+pZBnzrAs/7wyeT7ckEi88KcKO0HDUIIDWcCA/gpcKygcqQmAV9lqdzPYmY8sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=7mKHynCp;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=odBBF1+e;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6FB606A684;
	Thu, 10 Dec 2026 21:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE6FB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=7mKHynCp;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=odBBF1+e
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937974; bh=ezbeHhLB4w8/rI7FysbLmoI
	OfGq5LOTC5+ZE1Cqi5jw=; b=7mKHynCp18PYA9ToZoTql8VBRQGCmbx14D3syfRp+srBSqgNmI
	sPVm3hYDgZzSvg2xAvFCQj26+2X0EpMlSJCg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937974; bh=ezbeHhLB4w8/rI7FysbLmoI
	OfGq5LOTC5+ZE1Cqi5jw=; b=odBBF1+e53S1NKIAA7JHMWsZY2on9PJHnygLKbOqTlNfm4kHQq
	aNdT6JFxNTp45cmMGeVL8fMVgdnAVJPmN1PvCmdR/hSfB5Jp/mtYy8oCpgRqyTzU5oYqdaRJZ6T
	jHGPfBDz8txZB6lqhM/gEuGSBUI9Znm/tnQUqcEZi2f7aLDex//gRI9c1oLNiu/nROf5pXBdN9H
	HkSJOonI9z2J482yTZje7hIvPkcLSWPzAe+sYqu8iQe/uOWq7cqkh67e+PEjkRZVsNX/qBkBFlb
	eb5LmXEpAV1GKaYagK0+aZWFPkKO2k0GVJSEe1cgkVJzDgdpx7BUc9sx39twNzhvilA==;
Message-Instance: m=1; h=sha256:T6TwnG11ApgdEHUzuWYwwr1Tbuq7AKEKNHRKWZSV
	pYI=:1a1JUavdD+U6v8j7H+L6epWNc6z6wORZhC3xWGnuFkU=;
DKIM2-Signature: i=1; m=1; t=1796937974; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,
	PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0
	QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtv
	bnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVs
	Lm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRk
	ZXZAbHVubi5jaD4=,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJu
	ZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdl
	ci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2
	Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:est0NM0IQ2ZFgYxG
	lJ5ijJSVuvvRPEp3CwiZHv+50jXkujp+Pe5x4O1YFWP5WfeqioqGxupOmgjVCqYtykiKAQ==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAAA8dMEM=|v2-rsa-20261206:rsa-sha256:njNaC+VrlcGYvYgU+06GTq04pEst
	YXiF9udR804AiMkdbhqGZPp6ZkZCLeUame1FXw6kWe1uX6xsiURwWkUHziRB39GgyjJBxEQN
	cPgMIupK/j7i68zFbDM+WynZOJgmDqumY6oPdafnXeLVYDEXxx1pc/0aBhLo51nZZvFc7b99
	7X8UT6OzX9JC5ATxxqFgBqvVshGJXmZLIjvbBpDKt9O3J9obpjQHRUTx+p/+fVfGyFq1jYB0
	mKJhNif8AsmAqQiViVmXFFMWTcq1ZmqhbJtm2oLJwR8kS78tbGu5Wp9Jx+EbzWr4tXLZlVsd
	tcJEEfzCbh9ofcBabtzrhSkjyw==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Fri, 11 Dec 2026 00:26:06 +0300
Subject: [PATCH v2 12/14] dt-bindings: net: qcom,ipa: add support for
 MSM8953 and MSM8996 IPA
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
Message-Id: <20261211-qcom-ipa2-support-v2-12-262afa3b27bc@mainlining.org>
References: <20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org>
In-Reply-To: <20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796937958; l=6743;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=1a1JUavdD+U6v8j7H+L6epWNc6z6wORZhC3xWGnuFkU=;
 b=BYpPEW1oVlmQGHt0G9nmLdtO8VHgfO1GvcYZnRwC2qCpDrQXnPTfoA+QKkw+PPIybnPP2rlZ5
 ye7kc9Dzbc6BXAVW6m3zOFt+TWccoP/i/utocGYNpzn5rmoVzSjL9Us
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

IPA v2.x (qcom,msm8953-ipa is v2.6L, qcom,msm8996-ipa is v2.5) differs
from the GSI-based revisions: there is no GSI, no SMP2P, and no GSI
firmware to load.  The AP talks to the BAM DMA controller (a separate
qcom,bam-dma node) through dmas/dma-names channels, and the IPA node
has a single "ipa" interrupt (the BAM DMA interrupt belongs to the
bam-dma node).

Update the schema accordingly:

- reg/reg-names: v2.x has no GSI register region (maxItems: 2); the
  GSI-based revisions keep all three regions (minItems: 3).

- interrupts/interrupt-names: v2.x has a single "ipa" interrupt; the
  GSI-based revisions require at least "ipa" and "gsi" (the second
  interrupt may no longer be named "dma").

- dmas/dma-names: define them and require them for v2.x (the driver
  requests the BAM channels by name); disallow them for the GSI-based
  revisions, which use GSI instead.

- qcom,smem-states/qcom,smem-state-names: v2.x uses plain IPA
  interrupts rather than SMP2P; disallow them for v2.x and require
  them for the GSI-based revisions.

- iommus: no longer required at the top level; IPA v2.x can run
  without an IOMMU (SMEM is then accessed by physical address), so
  require it only for the GSI-based revisions.

- Scope the GSI firmware loader rules (qcom,gsi-loader, modem-init,
  memory-region) to the GSI-based revisions, and disallow
  qcom,gsi-loader, modem-init, and firmware-name on v2.x, which has
  no GSI firmware to load.  memory-region remains allowed on v2.x:
  it is used for IOVA-space reservations (a reserved-memory node
  with an iommu-addresses property that keeps the DMA allocator away
  from the IPA system table window), not for GSI firmware.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 .../devicetree/bindings/net/qcom,ipa.yaml          | 120 ++++++++++++++++-----
 1 file changed, 93 insertions(+), 27 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/qcom,ipa.yaml b/Documentation/devicetree/bindings/net/qcom,ipa.yaml
index 38e3830512fe..8aa0f2702390 100644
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
@@ -64,12 +66,14 @@ properties:
           - const: qcom,sm8550-ipa
 
   reg:
+    minItems: 2
     items:
       - description: IPA registers
       - description: IPA shared memory
-      - description: GSI registers
+      - description: GSI registers (not present on IPA v2.x)
 
   reg-names:
+    minItems: 2
     items:
       - const: ipa-reg
       - const: ipa-shared
@@ -99,6 +103,21 @@ properties:
       - const: ipa-clock-query
       - const: ipa-setup-ready
 
+  dmas:
+    description: |
+      BAM DMA channels used by the IPA on IPA v2.x; other IPA
+      revisions use GSI instead.
+    maxItems: 4
+
+  dma-names:
+    description: |
+      Names of the BAM DMA channels used by the IPA on IPA v2.x.
+    items:
+      - const: ap_lan_rx
+      - const: cmd_tx
+      - const: ap_modem_tx
+      - const: ap_modem_rx
+
   interconnects:
     oneOf:
       - items:
@@ -191,43 +210,90 @@ properties:
 
 required:
   - compatible
-  - iommus
   - reg
   - clocks
   - interrupts
   - interconnects
-  - qcom,smem-states
 
 allOf:
-  # If qcom,gsi-loader is present, modem-init must not be present
+  # IPA v2.x has no GSI and no SMP2P interrupts; the AP uses BAM DMA
+  # channels (a separate qcom,bam-dma node) instead of GSI
   - if:
-      required:
-        - qcom,gsi-loader
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8953-ipa
+              - qcom,msm8996-ipa
     then:
       properties:
+        reg:
+          maxItems: 2
+        reg-names:
+          maxItems: 2
+        interrupts:
+          minItems: 1
+          maxItems: 1
+        interrupt-names:
+          items:
+            - const: ipa
+        qcom,smem-states: false
+        qcom,smem-state-names: false
+        qcom,gsi-loader: false
         modem-init: false
-
-      # If qcom,gsi-loader is "self", the AP loads GSI firmware, and
-      # memory-region must be specified
-      if:
-        properties:
-          qcom,gsi-loader:
-            contains:
-              const: self
-      then:
-        required:
-          - memory-region
+        # memory-region is deliberately not disallowed: IPA v2.x uses
+        # it for IOVA-space reservations (a reserved-memory node with
+        # an iommu-addresses property), not for GSI firmware.
+        firmware-name: false
+      required:
+        - dmas
+        - dma-names
     else:
-      # If qcom,gsi-loader is not present, we use deprecated behavior.
-      # If modem-init is not present, the AP loads GSI firmware, and
-      # memory-region must be specified.
-      if:
-        not:
-          required:
-            - modem-init
-      then:
-        required:
-          - memory-region
+      required:
+        - iommus
+        - qcom,smem-states
+      properties:
+        reg:
+          minItems: 3
+        reg-names:
+          minItems: 3
+        interrupts:
+          minItems: 2
+        interrupt-names:
+          minItems: 2
+        dmas: false
+        dma-names: false
+
+      allOf:
+        # If qcom,gsi-loader is present, modem-init must not be present
+        - if:
+            required:
+              - qcom,gsi-loader
+          then:
+            properties:
+              modem-init: false
+
+            # If qcom,gsi-loader is "self", the AP loads GSI firmware, and
+            # memory-region must be specified
+            if:
+              properties:
+                qcom,gsi-loader:
+                  contains:
+                    const: self
+            then:
+              required:
+                - memory-region
+          else:
+            # If qcom,gsi-loader is not present, we use deprecated behavior.
+            # If modem-init is not present, the AP loads GSI firmware, and
+            # memory-region must be specified.
+            if:
+              not:
+                required:
+                  - modem-init
+            then:
+              required:
+                - memory-region
 
 additionalProperties: false
 

-- 
2.56.1

