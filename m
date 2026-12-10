Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885805;
	b=R7zuYH70MvJrnRxHRwGtjqy39/nRbQV7VtGs9TvyISVGmsQLj3A+lniXXfeNW0ICBA5c
	 Q849nir3+WrxNLmxnnBT4bqiqYC3CLD/xvrff54rQQA/+QNUR/bIDfgjZ22h0vm2WVdYa
	 ZeAHJlMelQxPSf6P+NFSeWZY4TzHWh5cgj857X6xDXnwBtS2OqQ6QKkseV99V/DzN0M2f
	 2VM9ogMD9/SQ2dQz1tAjnWLk4MssbnweNleCYXB77Ut6zvWNPNV/DkaY3r8TIV9mI5klt
	 oTpw0gAOzjXgP7mcfPMO9tRAVcK66jYY2lSWlOSvrHaVEr/eJjNhKGDD6aHBtoE83dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M1AoSPLhlqTdd8ZF1jXggIH4qHBevV3/1q2c6cOTyG8=;
	b=28Iz8tMxBWWKlL3xtSRgeJYEMDfeWpzgVLVdjJL+HB89V9ZcyIHSrOb/+yHjqYG4aI4H
	 dZ9jDASKPmGdC+Tdyt8sk/GuxN0U/U8lAbk2OhDc67eketokFgRZJuKgxqKCt2MBVytTb
	 Rj9CYZJdrsEZfoek94QG9S5Yf19BBzCD74Cyf8EWeZB1vgwQtwAutTHDqzO/qGcIEbbTt
	 ObZyU7YEj2fzD9KDw8A3Nl61mATdJlf+507dUyMU1z0LZPGi+ed02Nsxi0p8Zou3LzDP6
	 2yxE6bggkTTxMC4NGhaaF7o3NXNGjsdQpVpPWfDQ3ssfdZIjleV4xuX008x6m3VHZFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pdb49Rzv;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6493606A31D
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 06:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6493606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pdb49Rzv
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04fab527eso3308785ad.0
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 22:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796885804; x=1797490604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M1AoSPLhlqTdd8ZF1jXggIH4qHBevV3/1q2c6cOTyG8=;
        b=Pdb49RzvYdBF1x3Md71H/H9SFbpYrMYlNDn3AEfGcF4nixTUh/82dnXVVFu3W9HZRi
         ejV3YfRgWEeKLhlbIlBELgSH+LE6MffSRYmJTvySbAtElAid/1B6V6D3VzPx/t700Gyf
         LWWFN/ZlvSoM39oW6lunUg2gBwOmI+I66ZSCYsIgEUXIM/DCNwayfO4NhIb0U8PZSj3D
         2RjerEsgRVFM1qC2GOUGqTVB+YSzTSAT66czFH5MSPKrgM/ue4PKVmfEo5irprv/8zXP
         W6ofSBhEXTkzt5gGcuVvCbfHFMOyfT0DF6oAzZadCrwNkb8eMAJGrJKU0/+TerxqtSSv
         sc/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885804; x=1797490604;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M1AoSPLhlqTdd8ZF1jXggIH4qHBevV3/1q2c6cOTyG8=;
        b=LgpWXIMiAFvfYEbcGNixDrwOlZiRDGTa92mtrmhQjwonAv9nBpdYJ9gza9Dy+Z7FGk
         EOPKe0WM/UR24+SO+XfVt+Dzw4eGOxL7XBScD/YeDt/hGEYh3REa3aLVSurCQrc/8mEm
         MNT+Hv+zkCt7pkd45BgUmEq5I6+wd7NlkUre74RUpJAZk0OnjuqDAk4rXew3tCTye431
         nBmfOLqOSd4IX7Yx1mRipghWGs0ygssCKNATUAtmH7egETAdyY/y0DpgekVyLb4GJAkn
         qaDsMg8F3lf+RpDYQ0Bae7wu3HSWHPlFw/iE0x9RNwvM8ZAOrJk/feitlH/X411aXuhE
         XFFA==
X-Forwarded-Encrypted: i=1; AL+hErHTkbcGR4iU6Nfu08+K63A0saXrfn/5tSTafS7METCr/kkMkaW8dkEdwBsR5zHqwI9kYk7PYtJ9dxY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqjSXHQOZ50eMohTTIYBV+xW6oLtCZXVOJ09xqvT5CvoBbP/vy
	MlVnyHQ81EZq2HGFeSd7wi+KlUMOhGFnbR2LjKGWL6Mdvn0m3ou/u8FW
X-Gm-Gg: AZFdTZeALgpoEnwMGHZZ15/fruN/PYLdBXx7UcshzwhNC35WYmPqzZdBDUdbBEFjWC2
	Thczu0hGSU/BYl19bX5R6j2APyMXswZeBt2+TkMMTiBetq5mv1T2tByKMdmEF6Knrlan4NGTxds
	NfD7pfEiTsoH9RQiov8tuX4qjB4xWWgj8XZuBxgpKeKiqutxp8+2ZrfTA/DrecNq2lex5TYJk+R
	I0toaTK+ZdUgT1br6+wCD+s0H1bDftxaPD94433YIVXawYHSPFuEncJyrOivksng7W6ipz02dSw
	1d5HjCT+U5VNVvYEZ2mi4Xq/eIuQbighlJYGoRQ2grp6jkaxApxXu6n7Ja3cZ4gc/sBoyKKM/wf
	2ZWMlhWDinUrVpEbAY23KxHfJePxlH6APfpgf0x62eaSwdJnc98SQK1scLPjTCw4IdRB9C8sLzw
	whWyzkISy35fGFGwqEhuYZjmaf+/OX9RGBJ3beHOZmfrdBX4G4crHj6+M/ClU+ybN/nM0Km31am
	jYlx6QE813poLuSaMfjTr/d5+D7rrNQrUnxRa7v7x0YZD+Bq9D9e7Bxz1lQQY16VUlYQnqWTgmI
	W6KQ7WdpTygIVUikDsR90ykeOU+5oPeYX9DdmXb6AMK9ziU/wjPIsoi86lY=
X-Received: by 2002:a17:90b:2f50:b0:3b4:c66d:2633 with SMTP id 98e67ed59e1d1-3b86f518107mr5512828a91.62.1796885804016;
        Wed, 09 Dec 2026 22:56:44 -0800 (PST)
Received: from drobotics-thinkpad-t14p-gen-1.. ([183.243.208.134])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89fa419dasm1136213a91.1.2026.12.09.22.56.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:56:43 -0800 (PST)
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
Subject: [PATCH v4 0/2] dmaengine: dw-axi-dmac: configure memcpy outstanding requests
Date: Thu, 10 Dec 2026 14:55:11 +0800
Message-Id: <20261210065513.429109-1-shoubaineng@gmail.com>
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

The DW AXI DMAC 2.03a IP carries CHx_CFG SRC/DST_OSR_LMT fields that
the 1.01a register map lacks. Add a snps,axi-dma-2.03a compatible and
use it to raise the memcpy outstanding request limit from one to eight,
the measured optimum on the X5 DSP DMA:

  outstanding=1: 1175.693 MB/s
  outstanding=8: 2960.436 MB/s (+151.8%)

Changes in v4:
- Drop the DT property approach (v1-v2) and the enum approach (v3) per
  Frank and Conor's review. Introduce an explicit 2.03a compatible so
  the presence of the OSR_LMT fields is expressed by the IP version
  rather than a tunable or a probe.

Baineng Shou (2):
  dt-bindings: dma: snps,dw-axi-dmac: add snps,axi-dma-2.03a
  dmaengine: dw-axi-dmac: configure memcpy outstanding requests

 .../devicetree/bindings/dma/snps,dw-axi-dmac.yaml   |  1 +
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c      | 13 +++++++++++++
 drivers/dma/dw-axi-dmac/dw-axi-dmac.h               |  8 ++++++++
 3 files changed, 22 insertions(+)

-- 
2.34.1

