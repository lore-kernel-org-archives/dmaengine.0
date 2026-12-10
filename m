Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885840;
	b=uCw+Q8Pg+xh7dWbY7qWNr16lTWbP1AbpmmKUDKBW11gEkWlwMLumWc3jvxl7B5bE7ESz
	 LOAMDDHouweRcuYY7mTXnLWTJi9U7hzPwYYVWm5+FxqCJKLoEEebc4CKcQkOnd6ioupCN
	 x+qON22Vz4fazk5Z0iNa0BN7NwjSDpdxWfFx9WZHKWj1b2OvzEKP+uo5qErXjXJ18QwA6
	 kAdj2ekKkCOJglHJ4zZ6XcUFG41erA8kgPvabLw8FCBXMBYjZeUYSJ3Z5yMCBOg/yt9zo
	 juWRFDW9kxXI8OmRPSabdPx2/CGUqNqsY8V6H/LOQ0jwGPDZUXryVvkKFuDS7UheI8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=drMyQjd/3KA4whVFkvUm+upHDZQV+mWkj/xtUGJA0Dk=;
	b=VIcLyEYIsstm74li81uel0az4ebZYn9WXtQLAK/K1pLZYDYu4kBmtfsDRLGd/QfVkk0F
	 KIFYkLv9h2dPnsKt8RRWQ0yu8Ox/8MxrGy170LF5Oq9N7K0mymXRLQcn0bqbS03qom0ws
	 zKv+EVgd2RZuHeOflfliVYpsz+9eQnUvRcKzPWjVFsBEk6vqLufPkam5RRCrQso+dLXSe
	 +yaaL8qbe2WtgLnAJ82fPLXCzHjQHMR6/ZsKyhzR4gOA5n+FJZAYCMHFOii1HiF9nylgW
	 TQb2jV7QV4UlgEFPkyxDe1iWbz3ejmvMgmUpnlFdh+I6UboluioWvgFuRkpBoX7dOZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qhywl1Ww;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DBE606A31D
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 06:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1DBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qhywl1Ww
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so975637a91.0
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 22:57:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796885839; x=1797490639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drMyQjd/3KA4whVFkvUm+upHDZQV+mWkj/xtUGJA0Dk=;
        b=qhywl1WwUu0Ep2Gy9lbcvyndFme8c+0gdtQz89jSkDr6s0RgWlRSkHUTicM08acBnP
         ZF/oW58aQIqHCC5zbR6OppbPOQS/j5EcBCaYvtTdjpQgYPg+6+mNhER7SIQeRZwotx8H
         /bGHzdGoa/Al/HVyHHOQE/bi+4iiK4NHw2DfxygpOEyPGNQjGnx1xzlyDSRHaXD6VAef
         oD3vp+RozAZnVDAFHvogIkUj3WaGvTpFbMlLxSgCvo9wDIXdEySiqblmuYhDl3GwVP5+
         IuqvDVuEf6qrLh6hLrHfO2XIfyFwDBp8joxtAg3aHluJopxwF2Kw8aaMBvxrxqdRKyUd
         QOvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885839; x=1797490639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=drMyQjd/3KA4whVFkvUm+upHDZQV+mWkj/xtUGJA0Dk=;
        b=vVHCsOtsCIUlGUcL25UyhH4Mw1BzUrWv/YG5j/WpbqKL6Bgig1C8gcMknnAqoXOpE6
         PGzrZ7RIl7E9oxFRMyXSTXEAXT4H2FzU5P4E7N3jh8++4rTOuZzlSZEBwLx63T4HWdTd
         NXLwJCdqCjnpHm7eN8ZzFJBEHyjSv3EI6n+TCpnaCl02TW7RaYv5t0qsCRXKhRNtQDvZ
         DlV/MOBN2ba1zChVKHL1Ftl8FRKAEBspeLuYVINeKmVuvaHN9nxvMOlF0rPbZEJ/pZm6
         21jj4n6FHqhAMFqcNZ0O6wzjtTBo2EqiAWLgQvIJArCSg+mAAFFf5CtwPIADOJyzHQ3a
         vlJA==
X-Forwarded-Encrypted: i=1; AL+hErGd6JFFzp7JGiZi2eN5LzNpKTVz3LrrQCNQrPAhTMmvOM09dygeB8Wm0wwYEusXvgr4ynPJbYuxADc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEtXueLAuvinEYcYJngMj+R/eS0oa9XSbXme1UrTjSmmRySMHs
	P+YBUW3tgkSyN9Wqc8/kVBucJS8xNcXWNuTU2G75XiWRT5MkCKtLGoUU
X-Gm-Gg: AZFdTZedUEbUIW13VAjxauxycO/uXbCMnLxHVTCxgJ/K1XAxx/HQS0YMaolES5Vx8od
	aJtOeA5NbtpI+jfwuPrYI2FSePqQZeN5fWaor9sdMSfU1XfMwb5oai+6sV9Q337XWyr9QLM9AGJ
	+2kCwzS+UjP0TTIvfjtaloURI72H3f31P57G7uFsJ2dL/3tjzGnNJh2tFgO4dk94TxNWIK6hD7G
	RqE75HbuTc76DZOun8xRBAsAbPXtp27aeaSOj2EPSc0ybyYOUP2NUSScc7yu9TEOaCUAhhL9A3B
	HQIDaYoMeCQrkOyENhKUAAOPIFPcNnXHPw0xlagPoIEFw4SbuWrNyHpVxj0MIy84foAr3p1Gymi
	coIyj1YcmogsGFCPJVdD8+NOXepDj6Ba+U62z/8iJocx8G2+ohzFk4lx9Cu9DIUIXlqCQBvOasL
	j3wNMlfkLw2O0efVglSMO1/fLH266WsexBKcKtglXLQdE8lqEmV5A65FO4CJf5a0nn45Vl5+m2M
	GfWywOt/vditYiKeekermzLwvKk12YY78UNoZXSojjQY+HFvpAk8JqMRhIDXU8zoqfiQc8Yo8tw
	vvM2axb2+A3znrF3wiLdTegW49COzgaf5HtXLxYE5wFH+GjN9/tW8LJv8Nc=
X-Received: by 2002:a17:90b:4c87:b0:3b4:f92:ade7 with SMTP id 98e67ed59e1d1-3b86f4e69d0mr5292841a91.52.1796885839353;
        Wed, 09 Dec 2026 22:57:19 -0800 (PST)
Received: from drobotics-thinkpad-t14p-gen-1.. ([183.243.208.134])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89fa419dasm1136213a91.1.2026.12.09.22.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:57:18 -0800 (PST)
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
Subject: [PATCH v4 1/2] dt-bindings: dma: snps,dw-axi-dmac: add snps,axi-dma-2.03a
Date: Thu, 10 Dec 2026 14:55:12 +0800
Message-Id: <20261210065513.429109-2-shoubaineng@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210065513.429109-1-shoubaineng@gmail.com>
References: <20261210065513.429109-1-shoubaineng@gmail.com>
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

Add the snps,axi-dma-2.03a compatible for the 2.03a IP, which carries
the CHx_CFG SRC/DST_OSR_LMT fields absent from the 1.01a register map.

Signed-off-by: Baineng Shou <shoubaineng@gmail.com>
---
 Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
index bfd6d67a98e6..c9af4d3e00c4 100644
--- a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
+++ b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
@@ -41,6 +41,7 @@ properties:
     oneOf:
       - enum:
           - snps,axi-dma-1.01a
+          - snps,axi-dma-2.03a
           - intel,kmb-axi-dma
           - starfive,jh7110-axi-dma
           - starfive,jh8100-axi-dma
-- 
2.34.1

