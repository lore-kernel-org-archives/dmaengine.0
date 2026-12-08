Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751650;
	b=C9GWdG0p6XkRFRG4yvg3QeIuKPqGN5MbywIpIf6y6LTg+V/kMV7IfHK04+iUXX6yzLzE
	 UV0xA9dduxJsRoRHWLrk0tUZhHNTafqCmiL3GXd0W92TyxxSSQ81FLrTBfEFYwsZ9qEAd
	 +Dqy4FiqPx+8Fu7P2s1Tpou/BXg4C6KQtYyxYX/bF0nTSiZkrG0LpupExarYSnDtwZV49
	 WIhHIIf/1k0I0RXECz1EhfpaxS+j81KcLYn6TkiWrLf3gP9D64BEO6OstZ5W7p+ojm4Gf
	 B9M+QaSC3AUU9WhWvNA3Z7F5B/cWgQXrpbiLbmezRX86Zkxgbe+8PiaJEgZuHFNNxLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=99CMwpHO0BVQYz25xLWvXp3oCNhdg15D7K2JOfLwzvc=;
	b=rOxrZGynXz+H4NRHBbFvtUO3OxzHRXC6OqlOBpQtu4KR6FQrvaiokwnSd0+3jQedlgQO
	 J2E7UnhGIYarNFz1kwpIO+ePcni8EajMMEIMPABQRU7asCCwm1YKcz4TLedFKylCCmIjz
	 InVcIloM6e1Nef4ckqyxeWHyWysybx1Dy5iNd9rroZYS5IVrorGET23N+uRwaa52uJtrC
	 I1T1+WypucTJdXQ9m3EZxm8KeWlP8W+pv4Q9bF0aMBGkYYLbmCSvuv1sWxyJCSfc0Ts4u
	 Rrm7tlk9AK/LFaphjyUNVpKDo2gliUhg8Xw5Di1Ggd40l8AjxPSfpJw04vIv+DR0ndA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dF/DxbPD";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B19606A32D
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 17:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B19606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dF/DxbPD
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f11330e550so821825ad.0
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 09:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751650; x=1797356450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=99CMwpHO0BVQYz25xLWvXp3oCNhdg15D7K2JOfLwzvc=;
        b=dF/DxbPDLa61tjL6pse5I3N+R88xetAsy3gV+51C5ezVPWPQodGBiA/Wa50uEj4JR8
         eXCSUbMV5ydC1CxRIL1IDeiArhg6LhAJhY2tSpQ4wJTvEwY915H1WlukJbRsI9QP0Hnw
         7rVGTiwjG4lPrjv3hcbPO7dcjicaKU2xu6wYrT6Rj6/BIkdQ1ODEqh5Qd/oduua4RgLV
         NKR2PTKu9F0DKd6Pt4g7hh/q/pkZ5Tv4fKnFC9uqzeUQZoppARfCxegH626gey5Daw5b
         NL0V3YMhN81TGHpJF/CwRAAtiHZduEotrxs+7F+YfQ+QphLb8RBaiqT/fk0o6+J6v0MD
         JNcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751650; x=1797356450;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99CMwpHO0BVQYz25xLWvXp3oCNhdg15D7K2JOfLwzvc=;
        b=mNMUeMG296cTl0PJ3RoFBKITB1/zyEykNfvklUiQGktIQcLszy0c7bAbcKWl6kcWzK
         wJVpTL+dh+zw9mcrBhoIu+iPA3zt5LALS6ZPjV8NCekGs0OLm2uKzujfI/1pKBqSiwyt
         6ltZA+Zr/EG1AjeM8M9aXp+qRnpR0YkXRozLj/v8V7WelFbD0LMe4MjISxpCMYe+YVH6
         +aC3AFLy6wV+FvJPMX1etpamJjXFRdwZhFHTw7I5W+X69wOhodIokkEmFn0LuGfi4fQw
         P31mlnAnGIJdsNCWkDGiYFJ3r1zr05NQAv6VIEmftJvlqFrtHF0TtxR6jzP1aicqyDOo
         XbJQ==
X-Forwarded-Encrypted: i=1; AL+hErFkSA2lhi8IidtR7FA+lHZ/j/iYEyBmvGMuRnR6wyMNOwK6MICCYIcw4ll8ohQuAHqgnlnstnEf8bE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG05fOhc99+T9ZnyPMDyjDPAWxPiSGaSCSl9SZsgz1w1ql7lk/G
	PTBpVMKBwxsjrCxqtXyrfzISfUPbmdwAAPEyLhVD/8MKQiyMhwiCBPY=
X-Gm-Gg: AZFdTZemxyh0shHwfp5aV4TAMOL1v/NEwEBqTkAtxBQnULrycWtEQ1evQyPjSb/jVMX
	Y0Gf6w0Ejf0zbzG8PH/yLPWNDSV1GA9tCcPH/4GPLZpraFB92XXn6RT4RKtJyEOrrUxNYmlj8/Z
	uM+i5S6UQRsaVyyy5powe/icCqTUwD2u6QxaZhJ3WxP3Ld8Ewi3gb+O/4BfMrgBG0UAG4IYt6Er
	z8PPr2GUwNLSickB+ouKuZbd8DNxFdkVQ545Gt6znjpl/8b08ilhf3czAh5xzz+xudM2gip7T4B
	NUg6NVTkhRUTAUC7kiwZaBb9ldujxvKnvd2qO2zla388d+zbPRjAvh4MJgjyPcE4LSeP0j3b1fu
	TMK1nxN4GnMTngOsGg/9adL5kveZ/vwGmw0csEYknMuHrDoFSUFDe10TVAfUqLm5Xyb7FLdbhC0
	XlSxPmtEmLLhTNB3y2p2uCLcgP08g+3B9eWK+tS+tyHLFcGvoIJv+t9YZAjO6l4/QQ+TJzsS3Ni
	vIaqJeLfEhGM5TSDViXCvVJYtJkygS2WOlyOdGnG9n7RGhMTRUal3VFijgZdxpZ+KR6V8b1PMI2
	fuG4ELrDJHik9tBxyvN7KBPpWopstRS9S7tSnajomjK0/s4MylMdTWd4xb5GsrsFzW0M
X-Received: by 2002:a17:903:2391:b0:2db:3b35:1ac6 with SMTP id d9443c01a7336-2f1b9ec745amr152372835ad.5.1796751649755;
        Tue, 08 Dec 2026 09:40:49 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79904d6sm70903155ad.76.2026.12.08.09.40.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 09:40:49 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Sean Wang <sean.wang@mediatek.com>,
	Vinod Koul <vkoul@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] dmaengine: Fix channel unregistration in three DMA drivers
Date: Wed,  9 Dec 2026 01:40:44 +0800
Message-ID: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
X-Mailer: git-send-email 2.50.1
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

The DMA core unregisters channel devices by walking the channel list.
These three drivers remove the list entries too early during teardown.
This series keeps the entries available until the core has finished.

The first patch reorders teardown for MediaTek UART APDMA. The second
moves TI EDMA slave-channel cleanup after DMA device unregistration.
The third preserves the MediaTek HSDMA channel list and withdraws the
OF DMA controller before unregistering the DMA device.

The affected driver objects were compile-tested on arm64 with GCC 14.2
and W=1 against next-20261130. Not runtime-tested.

Static refcount analysis identified the problems. An LLM assisted with
code review and patch drafting.

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
