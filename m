Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784346;
	b=z7p8pEEi3bB+G98yukxKRagYkewh4Wnn9UIEpywk9ASKiJdz6aeJuWGF06yW//p81yjh
	 17NFkqZ29iOz1SWaXVC7MQoiucWtUGAMjtNXg79PAXBHwN4rz3ggbROy0szb11KIqEfz0
	 HOPZ8J+B+XZNyPbqhex+VJDlIQxrU3hOK/j1NwtfLZnQHs5CzX/NJXvU1VSzy5Ik/Jd6N
	 6rmwkPszyA2t3/2JQekuhXVahDg0sIhjp9av6uQiDuzxKOje0oqgmQeCoXhKyIytWp0vh
	 61fvXiZoiwZUoiTJ5Cm9YXJ8AUqQhFCk1kt9GbJoVGlg1kWbp9jsMsHKjHt3gPOW1xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=god1iebsjSWzKgtDc2jRDHVF7wq3KuPuNt53M85wF8k=;
	b=p7imKGw8p7NubDuGItwLlP+M/uoLkYDA27VUjD+rEmp9MI6ef8YiBdaI3Qh2Ur3o7xVy
	 jYMfApP+0UbdkKeSobmtwfu5aRXo1OX3tmmdelGLDZqJPEaCYb3N75SJT/dnQmOAZtgr1
	 KuepHpx2KFespi7Syv+t6uyMiGs/m3uMgaXaSle8Md+0XG0YP/owx2V6xQ1JxQ3ExN+lk
	 XYMZMzg3Ua/KwO83NVlRGqbPpDmwq/Tf8CemD4ZFlJwfqj7syxJ1NWc4l9aP7E1zdbGSe
	 r7UzOOz3ldtkOv9sRZTY44fZYgLoWWCDttVj3YsgWWoXZrbsiFQoy7xJkUU1EuJwM6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MwO2T/j+";
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E74606A32F
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 02:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51E74606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MwO2T/j+
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f01f296937so4241445ad.3
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 18:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784346; x=1797389146; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=god1iebsjSWzKgtDc2jRDHVF7wq3KuPuNt53M85wF8k=;
        b=MwO2T/j+PIlf//uGDyqYdfWFajFx3Akbv/aOFZ6hG1GlqVi/Opw3ROnddq/UP9/7Ny
         S2dyA8UTzLXZE4g0RPr71GExL96hWGwKQSrn+qtwmOEZX4Agg4zw1LzYrQX5DaKr7960
         astVLJ4rMkDwX6moNJ1EosM9S3AQjpYuilH0e5WWIKZoDMAdAb2U93eBv1M94CXby4hL
         zxYYmNJvbBGuLELe1nYpqXFc7wBPGfqxDugek3UqCP5MeLAWE46QumeEPD/83hma2YKx
         RWyp/ufjj0DFa8LPjXman60tjYVrGcx1icyn2mAwS4xbzkdBG8HO2R6lnl+mOk5AtVD+
         QYiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784346; x=1797389146;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=god1iebsjSWzKgtDc2jRDHVF7wq3KuPuNt53M85wF8k=;
        b=Mx8Ju+tz30SOnMFKeP9QoQrPBQ8UTVdHqKwamYegr9rbP9IiGe5O98nH7YfkTtJLMA
         oCdeI8OtOyRFS4jlRNAq+Puc/s+tpJ6pOPBlsOmqTLmhX2BTm1byn6vSB6QxFS18fuhn
         JPLET6ZXROGC6a34ycadE9+8XIOzBAh36/SgtVG8VlhekWnmXy+WFh+lLwYrn5xY4m7D
         1HcivtK8PCo0S6IP1K29IYuApKkD7oQM3GKEQZYTsX8IuFaosEcbJeIRZZL+W4sJZ+pD
         gsX7uWf/5/2HADZ2/9pkZgzfCJM6Yo8gcB6+k7R3NrIIBLZb4mkTW+9tRfc17hcUkweZ
         lvsw==
X-Forwarded-Encrypted: i=1; AL+hErEhiFfkcqzJ3VCeHyJ+29YPyYy1CVAtme7ujbjAJItTRcXXldaT99X9o3IICSaYGMSFn4fWHFfKchs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuA4ygNnuP6TCG+dpufjKovY2Riqdk/h39MP1qKPOHKRsYF8iK
	RQethGFoiR0Sf5sGZT/91eN0gQKAtIBF47+piZ+XLlkIntXFbwt14jSX
X-Gm-Gg: AZFdTZfkvq9ZAgUhRgMxddF+p6Cx86le4wfvq9aw3MgSo/TeIAcsF/28iH7W7MX8QAS
	VPTmB59Tw00J1ArxdsthbhcgMBbQdpZrRGkxgxju4pxvjMKry4l8FcaBu8obbkOUwJvp0sgEeox
	J1PFZYYd0q4XQSQVcvrU3B8aPqq22dVLC/l/T/a5JsZLUwaXvi1ciOaGTUy46cx9uB2QLHGv/PN
	CZ8tSi1G1uj5vuWn3mcueAibNnbhIlQonrYDMoaZm8q7Wei9z+yJqujx85kHxq1LnYSxrzPJTwG
	YNEUx09JpOKzrx+X3eWBKIfg21XdM21yWWSKLzSXd3Em4BXeKiYBhnv0Orru86N8uXp00fQagWD
	ncCR9rKPjcxSj91CtSZQzT9I8uCwryMx/Em13rgtKKzcQO1E3vUzvwkAKdRupOjjw5ZQ9mGUE6d
	1bfGxv38cBUdleRxj6Bs9mAKm2GkXpLaCA7gaUky0eIeBBkIADF+XnKlYSsP5B/COKf6QZL3ydO
	M6DNZyRsWspKDz+uFuEqAROs5tYp/Q3FabST8a/JJjvROZXWJw3Ge25QRJ7ZG/2zTi3ADiFOMZD
	D7Mk2YsbMafJ9JYA+4v1ypvvTxfREB978Nt0J71jdK4Nb5mWWtTo2cXreLI=
X-Received: by 2002:a17:903:4b07:b0:2ef:f37c:723 with SMTP id d9443c01a7336-2f42c42f4ffmr12176625ad.9.1796784345638;
        Tue, 08 Dec 2026 18:45:45 -0800 (PST)
Received: from drobotics-thinkpad-t14p-gen-1.. ([183.243.208.134])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5c64sm5508345ad.29.2026.12.08.18.45.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:45:45 -0800 (PST)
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
Subject: [PATCH v2 0/2] dmaengine: dw-axi-dmac: configure memcpy outstanding requests via DT
Date: Wed,  9 Dec 2026 10:45:33 +0800
Message-Id: <20261209024535.1817372-1-shoubaineng@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This series lets the memory-to-memory path of the DW AXI DMAC use a
configurable outstanding-request limit instead of the reset default of
one, which measurably improves memcpy throughput:

  X5 DSP DMA (405 MHz, 128-bit), 4,096,000-byte copies on channel 1:
    outstanding=1: 1175.693 MB/s
    outstanding=8: 2960.436 MB/s (+151.8%)

Changes in v2:
- Split the binding into its own patch.
- Extend the binding commit message with the integration rationale
  below.

On Frank's question about fixing the value per compatible string: the
generic "snps,axi-dma-1.01a" compatible is shared by several SoCs whose
integrations differ (the DMAX_MSTIF(i)_OSR_LMT delivery option, plus the
interconnect and DRAM controller behind the manager ports), so the safe
and optimal limit varies between instances of the same compatible and
cannot be pinned to a compatible string. This matches the existing
snps,axi-max-burst-len property, which is the same class of integration
parameter already described by this document.

Baineng Shou (2):
  dt-bindings: dma: snps,dw-axi-dmac: add
    snps,axi-max-outstanding-requests
  dmaengine: dw-axi-dmac: configure memcpy outstanding requests via DT

 .../bindings/dma/snps,dw-axi-dmac.yaml           | 11 +++++++++++
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c   | 16 ++++++++++++++++
 drivers/dma/dw-axi-dmac/dw-axi-dmac.h            |  5 +++++
 3 files changed, 32 insertions(+)

-- 
2.34.1

