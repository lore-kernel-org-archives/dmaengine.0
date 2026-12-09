Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784352;
	b=ML5RfTGWnbm/kk1X+4IfSdxdAzcOEHUBx1O48xeCnNq0lvvATqxhDj5UkV/hPMaQPxAr
	 Esgu8uYZSfKGJRxaLmMaxtXWRsh9X4a9HSMvLvcjOe9JPJwhiKnF8T7FeB6EZpb7h4npf
	 gJrRLmg66irxKAcA+ZWFnfQDMhqx+Bn9wMK8FVOFtOtY4DFHBvjiZrpTRt4XLw7ME/Ok1
	 Z8gkI2Ud4BQDJpBKMClTnEy/S9Rkfs7VDMjhkH36RIZryuztX7bxiwlGhdODxFETiW94H
	 lXgALekn4sropc9QPvKd4KbhTfE/ytOn+SJEhjOdxFHRRkBmSoR83avLTh8zIVmzMFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=riZXFPrKST/Ip1SegMnh1bBJXtkd4iCF0TBsuoSpEe8=;
	b=x5B4C9MfwfAb1kRg2E6Id7mRH5gYe+oCxG/wzFSNzeqT4p/MUwsCUWOh2Sh+Oof1FEsi
	 HftJE7lpopMEkh7cX8SoCBV6VyeR9mp/lH3IF0JIJCVgYElB9FTsqCviT08qW7HC7b0PE
	 l+7xUbjIMdA6FNU+oZ5O9R3redJrhM7pbNVdZ3WAmWZxiMUPgrZqLq37a5U+3Zobi70CR
	 fJVbJBbG3SZq/x48jSTGODsCAe7ZNZxQ62vzgQEC7nStK2nyHZcZQ1g++AjktS1tPC1LA
	 Vam64EyTNMBAqaOYS00jYmSkLIhkCVhLZUj7tKnUjvemH466ISlUj36axPkZnDMMArg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Qd0IC69/";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0AA606A330
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 02:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB0AA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qd0IC69/
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0458cc9easo4782655ad.3
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 18:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784351; x=1797389151; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=riZXFPrKST/Ip1SegMnh1bBJXtkd4iCF0TBsuoSpEe8=;
        b=Qd0IC69/T8j9lAxu4nAzK45ufaLTzWsUifJ0DZgHgz/S5D+LkEoLgUFDbckAzwMW9n
         LY4w/Z+Z1jT5NkUwkvH0hdA0oGsfgDiGUBp/ftMyEbr05tkG1IdIGLQBr68gBa2X2Yo+
         MHq6bOfLK02x/77TPAL7bvAdAdCEngYJIzs8RmPtIkvTI0HCQ+EPP7drzzWmG6/bNlbx
         02iI1bG/N6ciU0h9V2gIY8Vv+Ao8SMiScLy4VFFNl51Jh8ueuADB+JHMkyMk4GHhsItk
         BXv5hj6j2IEKQwjqiMVMdrP1ZuGoMpeVQvPLmNKf7WJrz61snlPpWqvg00NH3cFshaoj
         1Grg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784351; x=1797389151;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=riZXFPrKST/Ip1SegMnh1bBJXtkd4iCF0TBsuoSpEe8=;
        b=f2nBzjUPer2qibzIezgrgWbpZMtqYHQ2ggyTTx5wanKTECtzMwRepABQ4sWFY3q2Di
         pWN4cHu9pweLaY/gziFz5sjniEztVhpmb8B3Uedhl90TDydOIPDVcx24pi1NRZnRFDln
         cTSKNz+HgvF7jM7A6dG4dLkBlwW5XcChjnNISQq6BB6nwhrubNbNfDCWZTM+u18aK/kX
         3NNlCt2iqeY4s9xtrCEvXPyD+lON8f9n3Lvx24+kugMcYEDaX8UYFE17uY2dvHIODopz
         maFdGVCZkJDmTqwp0Nad1qFJpSL1qf8lZ26yfNHRBzaM2m1pIGrQCQ6W9Cl8rR5NRoaa
         9U5Q==
X-Forwarded-Encrypted: i=1; AL+hErGB0mjErU3ugimqUiqW4Ey8W2vs5jbQ8DT3ZFzYn9ne0q9A7tytCApcdqOuc0YNxI1BtgEX5xfLYkA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpJCGDZPxxtBNKhI3Hj+CeARhxvXQ3QnmUu+yUY3yvouEQCL95
	+HA/xq8WJMRfDrHo3O4Yg/We+Gdi5yMlNo1/A9hZaF6zglvioz3Hm7mc
X-Gm-Gg: AZFdTZdL5BJoPWZyoF82hy49NIKIsFTJK0NpqTY1s+r99+ZWT3IvGHJ4MR/1KlWj3Th
	3eE4XAswehHEOKX0AGOBgZhZOxq7AG6dUVpmNn9o8ZAKdyUsMhwS85XMMgtCouojbluU4rxvUn0
	M1wbOoTKm69mupQGXi63W+14wgHtjgjJlCyejGv0leYb/XICjEyPSgzhg8SlMcQOv8qoNYHEH9a
	zpbbgae0akEWOasPH5TTFgvY9v2bFR/Y4KvyqTzY7PjhOCp7a2cuF9Q1y9zlvt7LbUbi+jS/3vk
	S7k7iofxBrlAvkUULmEH9RBwiYOZQOL4xlHTMb3S2v+H1WMqj/5UZpR40vw3s9WcP6DMeFZqv2x
	6DCZiMdP+WqxdacP3KrpDBxUFVf6P/FUzvyCNzy5VMHdmw7gpXCITV9+7w21xNEN7TW1tmzLCoU
	ZwdxKIIOz6RO95ViITrPJtzajYrNsYmc6TBRsWSNlj/QktZcv3D0s+tPLT3emrX6vLq/oPJWovO
	Nu9cOoYPtHdFcll+U2eCgizTIhLrbW0Y3OSwJeWd8ciAe+isLWbtvu6RG7M821VqS/2/qprh8tm
	2IT6RgKHBfM6Y3cnsjL7icvvaaKSYtlf7Sv2u4pVbKMnggLSbmH7P7+l4lxsnrc8wPPKpOpcde4
	XLXi6
X-Received: by 2002:a17:903:476f:b0:2ef:e946:cdc with SMTP id d9443c01a7336-2f42c56cf0amr14313265ad.56.1796784350946;
        Tue, 08 Dec 2026 18:45:50 -0800 (PST)
Received: from drobotics-thinkpad-t14p-gen-1.. ([183.243.208.134])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5c64sm5508345ad.29.2026.12.08.18.45.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:45:49 -0800 (PST)
From: Baineng Shou <shoubaineng@gmail.com>
To: vkoul@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: Eugeniy.Paltsev@synopsys.com,
	Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baineng Shou <shoubaineng@gmail.com>
Subject: [PATCH v2 1/2] dt-bindings: dma: snps,dw-axi-dmac: add snps,axi-max-outstanding-requests
Date: Wed,  9 Dec 2026 10:45:34 +0800
Message-Id: <20261209024535.1817372-2-shoubaineng@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209024535.1817372-1-shoubaineng@gmail.com>
References: <20261209024535.1817372-1-shoubaineng@gmail.com>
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

Add the snps,axi-max-outstanding-requests property (1..16) controlling
the CHx_CFG SRC/DST_OSR_LMT fields for memory-to-memory transfers.

The generic "snps,axi-dma-1.01a" compatible is shared by several SoCs
whose integrations differ (DMAX_MSTIF(i)_OSR_LMT delivery options, the
interconnect and DRAM controller behind the manager ports), so the safe
and optimal limit varies between instances of the same compatible and
cannot be hard-coded per compatible. This mirrors the existing
snps,axi-max-burst-len property, which is the same class of integration
parameter.

Signed-off-by: Baineng Shou <shoubaineng@gmail.com>
---
 .../devicetree/bindings/dma/snps,dw-axi-dmac.yaml     | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
index bfd6d67a98e6..2bfe7f3041d3 100644
--- a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
+++ b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
@@ -134,6 +134,16 @@ properties:
     minimum: 1
     maximum: 256
 
+  snps,axi-max-outstanding-requests:
+    description:
+      Maximum number of outstanding AXI read requests and write requests per
+      channel for memory-to-memory transfers. The same limit applies to both
+      directions and all channels. Peripheral transfers retain a limit of one.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    minimum: 1
+    maximum: 16
+    default: 1
+
 required:
   - compatible
   - reg
@@ -187,4 +197,5 @@ examples:
         snps,block-size = <4096 4096 4096 4096>;
         snps,priority = <0 1 2 3>;
         snps,axi-max-burst-len = <16>;
+        snps,axi-max-outstanding-requests = <8>;
     };
-- 
2.34.1

