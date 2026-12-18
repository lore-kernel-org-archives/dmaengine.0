Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601214;
	b=TyNeag7hlGC7QnapkYeWXZRyWkLULTJWkuUU8ApOtbBAUSL/L+3Po154RT/lxaq7wYro
	 Bk9/l+/3LPhLijDvFhYg9KkuNuFKSKKvA4qKSPPgH2uwdNTAXwB+Z/EjYIK096qfqibad
	 eQkD8MMW9an+sxcIZc8eS/lThRpUz/0eluSGSqdZnL9QOP+LrGYwXiXSsI2Q25vjmDxDs
	 RaiKr/bpcubzU7D8LQlNWskZn0TgDy/jGku+d8EUxLpmsYpSQyDP7/abIo35CgSVHaFPZ
	 cwVQqPJka7gHjnU0ZG/TZNMYUpcpf5QkDfp13th0VnklN4HTJGTT84il8YWbRFkxcbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=smHVh7/md0rJAttbgPwzrdttOBwY9x7keP9JFvpIPsE=;
	b=zILFGqh61OsuzXaEbzx3wkBUMj0SlqjGupCMWcDL7oIHi+6ve1e7lp+3v/J7RgPaYOZz
	 avVAB4BCUHFyqRI4e6pKwrv6O3jifkbzYSyUW5z5SUQIySw8Gndd8D4UReNyA/GIY68Lp
	 Vil/WeGtRhrOdOnSJv2H1llzMgzOrPqopepHUcP3y8Gayi5DI4Q3nzOkkXMQ+Zp+uX8h0
	 mG1FDFcoSfreNnE0uFt0Ph0j7HaFrdijf7k6JxLxxpp9VYuGg5OJkp0EXysBweTCeZJzn
	 dxHTa544gfwHKWIP2Rg6jlvF8LfiY9zSLFWSqViVIPLZnR00PguaRYTL2bYr9BTsh6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKeLsNxK;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43FC8606A33E
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 13:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43FC8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKeLsNxK
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c566cf8359cso313151466b.0
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 05:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601213; x=1798206013; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=smHVh7/md0rJAttbgPwzrdttOBwY9x7keP9JFvpIPsE=;
        b=PKeLsNxK609lOkc+K1rRqHtwxbgTuVhxLAPPPj8FgPCp/Xo4Y+mMNSGIZFb9P3xw9s
         8HX3MUHFcKkQlXDiZXWz0XukkX5tyZA9bkzqn/6IUUHuQl9q/do3OkofkNu6lrxsc+3i
         JU1YbvrQZGkg4/v6xCMHWRwGfthjjjuHux8G6mGshy8hGyi0lyApeFkIZa1qzw7ZfSWc
         rsrVHMk9/+/Pm9ynJhmTVOnK49DBR5uu/nu2nBotlf4EcTUQx0VGQt9GGtGxg9Hh2Zzp
         YaoQVU3Qi4vCw584OlbEW9qBvSBwtXdYTB1tYRCu8/MZ0wRX+veHdBeljwtK0z6CeQZ/
         A76g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601213; x=1798206013;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=smHVh7/md0rJAttbgPwzrdttOBwY9x7keP9JFvpIPsE=;
        b=FcGeUVT08xLUTM4bINOMLDPhpha1EqePDz3ncVijKM9hqYVtVA6M6aKU/4/CCwiBm8
         M5wSfuWLiCm/P8uCdAcUfQB0VnfAbG0NatWv3fNG15/YIJZufJ5CFR1lc/cGFcuLe/Ls
         6CrjcY7QVhy40EJyuwpvnSjdOGPjFb1khgQcmnLQmEtH4+6du24piRZpWKU2ncMHrv3R
         muHY3VeVcANcOOb0QKoVsH11aQEYYxStlFMD7fDOzTlEQcrrk8mUHpcd22ZlkN0m0mwE
         b+5f4/lQas5s5LOc1L1Qr+zkiLgY4G2lsdssdPZ87Rs+ieFohpwt59BR3evKh6aatbXb
         +MRQ==
X-Forwarded-Encrypted: i=1; AL+hErHnoyilBrNEAt7nEmjS0ezwurV8FkXE09RRHraJeZGEGucVCvUPjjTvcrDGHyIR8ScFjnJxtAobvyI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhaCA8BLGjHnEW3Uuj4cO11faLJ0F6lMXXNTJLQn4wM5FJIJ/U
	SWsX2A1bwIVjyHrPVIvNd6wOWsKp1L4owlUs0rK/rmkICTHYGmyxuOPk
X-Gm-Gg: AZFdTZcGtGIsizR+ITnziu2fRs1otkK1qGs6spTmsoGU2fLiw2EMy1ggyOdB5aquVTt
	ch8JHVVJiOZ4SZMArFLF2wL7siFGFaDbAJ3QYR0zEO6yqvruqYlNVk4+fOZBYPsyb5iLqXc+ETF
	lfswsKzO04MCCtxRNgUnMeDD/spQol4hIvKPCBvfvBajHwXNOibWAzlCfP6j9sEzVEJbcG0yP9Z
	AEysriG1s/jTRudEZtgQ9W/9ejUcKy3wBuksDPYq526kpQkmBlaSCpMENvnzrndHKTpSb2hJ3aq
	jdzTqkfftYGynZKvZppE6QYU+zV1prAf+u0UILGLqlpThYnKrXneZmctAnaEUk3jVTOWW2T/Naq
	yxI8pdkxE00l3+3FDtHXd8y20pTaG0Qx3hd9DO+f8Q6CqYvVThT0Yhz7ygNZzwPQggaevF3LJug
	Md3H4KhbvWMF5jmPnwt8roPmPhc0+S4TdFMnafzyf2m8fU3lZzLA7BcR4XiBVFGyX9WpHQ+sVV4
	AIh7BZ0qFMLUnEzfztyIP+pVoMHObvnnkqNAEYaavn/JaSnHGL4dLNVZVHSW+jYZQj6MKZ5Bouu
	2ZPywk498V+DUH79fWLBYYX6xzKgXn9PyOB78uTLuxehB59iYE4ntUJmL8Ng7FmY
X-Received: by 2002:a17:907:d9f:b0:c55:47e4:6869 with SMTP id a640c23a62f3a-c56bfbc519bmr176968566b.16.1797601212621;
        Fri, 18 Dec 2026 05:40:12 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf0absm262451866b.57.2026.12.18.05.40.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:40:12 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Subject: [PATCH v2 0/2] arm64: dts: qcom: sc7180: enable GPI DMA
Date: Fri, 18 Dec 2026 15:40:05 +0200
Message-Id: <20261218-sc7180-gpi-dma-v2-0-60700ae295c5@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12NzQ6CMBCEX4Xs2TW0KH8n38NwKMsKa4SSFomG8
 O4WjBfn9iUz3yzg2Ql7KKMFHM/ixQ4B9CEC6szQMkoTGHSsUxWCnjKVx9iOgk1v0GRZkSZNwYo
 Iwmh0fJPXLrxWX/bP+s40bZat0YmfrHvvj7Paej+5/pfPCmPUJmfi+lSc0+TS9kYeR7I9VOu6f
 gBklUn3vgAAAA==
X-Change-ID: 20261111-sc7180-gpi-dma-a77963d9e1cc
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erikas Bitovtas <xerikasxx@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Vitalii Skorkin <nikroks@mainlining.org>
X-Mailer: b4 0.15.2

Enable GPI DMA controller for SC7180 SoC. This can be used to
make access to I2C, SPI and UART peripherals faster.

Tested on Samsung Galaxy A72 on an I2C peripheral, in particular the
Samsung S3NRN4V NFC module located in i2c0 0x27. The peripheral driver
is not upstream yet, submission can be found here:
https://lore.kernel.org/all/20260811220135.472380-1-jorijnvdgraaf@catcrafts.net/

Signed-off-by: Erikas Bitovtas <xerikasxx@gmail.com>
---
Changes in v2:
- Aligned interrupts by the property.
- Left GPI DMA enabled on SC7180 by default.
- Updated the author's email.
- Link to v1: https://patch.msgid.link/20261112-sc7180-gpi-dma-v1-0-2a8eceb49563@gmail.com

To: Vinod Koul <vkoul@kernel.org>
To: Frank Li <Frank.Li@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: cros-qcom-dts-watchers@chromium.org
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: dmaengine@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Erikas Bitovtas (1):
      dt-bindings: dma: qcom-gpi: add SC7180 GPI DMA

Vitalii Skorkin (1):
      arm64: dts: qcom: sc7180: Add GPI DMA

 .../devicetree/bindings/dma/qcom,gpi.yaml          |  1 +
 arch/arm64/boot/dts/qcom/sc7180.dtsi               | 99 ++++++++++++++++++++++
 2 files changed, 100 insertions(+)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261111-sc7180-gpi-dma-a77963d9e1cc

Best regards,
--  
Erikas Bitovtas <erikas99876@gmail.com>

