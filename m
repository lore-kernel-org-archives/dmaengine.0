Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782762;
	b=XHX6G6nBfOO+klZk1KSUqjosrjNJJM8CaQqsQNmaccjLibPH/dGjuLBnTpLf9JQ5xM6c
	 C93eQt2clxE2iforxFDRC/1BIb+Z/b2HezyNYNuhyfryDkc7tfeJ7gOXUTUk6bqDy2DN4
	 3rkx4S63IfJKyXjbc+NsX6JdBf9ZCXjJIxAvX0832+EUCER6vqIkNKirXWeE7qVnuBcwI
	 vSZAdj13plhnurh3HDizgFX/4i4L88j1iFBbUIa0PUZ9NDd0tZ5tVAQr/07sUt/0CtJOs
	 DIf7qlZ7bNr5nhLVW2Hi4eOXAfEd6dCKEgMKu1iDC8DMDGo0EowEtFbuKZkD8DSF7eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9AMNTkYYsoq6QxRlHgPy2e295xrxAOc1jPnSZ7dxB2g=;
	b=OEIHICFLHPA/n2r13wOaImB3T4fMyZXYZxKKyG//pBoOhL2QKeCWQs9SHIap8GrdRcBX
	 9dtNdMrs9CeKY0tRJ6U9hL0igHXVuh9UNRDEHCcDPEnmcyaaDSudC4JIr7LOg4Ncl/3X/
	 6G3zh7ap/4BLOI1chA8ZbIlxWBFqHjvAF0NyMbcgNgG7Ws2ktatd3YM2GNpCRQ6tg5g9B
	 TVNBBXobYRk5NBEdlPuZfahDSQPI+SLmJAr654TDBu12UQee2AB6xvTlD0RDP32B3Z4So
	 QAkncaDVwy0buX76dSVpnOvP1DImfumMLrwci1K0GutGoHCe2JSeGqwemauVOsmcGuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="phP3/4iC";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE74606A334
	for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 16:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EE74606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phP3/4iC
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8323bf3fso3311525e9.2
        for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 08:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797782761; x=1798387561; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9AMNTkYYsoq6QxRlHgPy2e295xrxAOc1jPnSZ7dxB2g=;
        b=phP3/4iC9UYsbUMdCN62c88ZeeqG2303fFsU3HcIbwFxFFlgmRN4tfyR55cgWGzE+w
         EUmYEhXQTaNmP4UhOMZtn3BRZwXCPw2qwkveVMIq0goaPYMDAg1By9bTvha4EtPhUTaw
         Pm4n3GJdt7qTBsCijKSDwpKKjvuvzYTAEcwa/N+D+reWUUeim3AS0ioJpTw0+krGmwJJ
         24spHgSidh1g0fYn0F9FQhzG8qiTPyoeHalW0LGZFle3YFPyVGB5RYeFnLX63yn9AOAg
         KLharW0WSthbrnYB9YDcO1UH/jP3WfMaUbZ0vzJGu8TLsz/7NPdU+/cAVuM5tnIfypsP
         xsuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782761; x=1798387561;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9AMNTkYYsoq6QxRlHgPy2e295xrxAOc1jPnSZ7dxB2g=;
        b=Jr/KzqHIcz3acQoVB2iapm1Vhy6tnc5aHsNqQ+rdYgzpMllS06WUxm2T/7sFg1Bknk
         nBEIjNZvOZhaoYynBUNMD6vaIIEay0KdTFbU/x2Jek1Fj+deZXlN9fRCjg2DCu+m7WB/
         5JI1NS0MQ5jcF2HmCqQj6/x2dPGLGeDnE4NCTeM7vNlkFu0Nul4K5smrvwCEICzz3d0Y
         0hX+bUkaD5v9Mgb95cciB9hD277jp+aCi1h3zE7gT58kenvxpPrUM8XB0rXveDYMIiH4
         O8Bc6k0pMiyZJU6NXD4i184Vn5hDOPNFk9vdWp5EJLOeKPwdyS2F5ebo1EsLrzaNd/AM
         bcig==
X-Forwarded-Encrypted: i=1; AL+hErGTnigoPRDNvVGoAJyZClU0TbVPOyTR9PCLlceCUVGvfwHCDp0XxgT3SsIPk94gZSa+DhyG+fRpCK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLUmHDfLSXot0YUIS/bRg4psbsJVWS/WTpHPYtD4VStw8vnGad
	DcAbD+XbVOxvb2hInM150MADvSfYaNDoVPLbejK7wE7GB1OQmHBGwTlT
X-Gm-Gg: AZFdTZconRHkRSoqcEapPjfvnI3/XOqsewrQHXc5g3wvLuPBGB3RXeVRLZEhRrTFSby
	7ZksDkvpAUsqleEiHqvWJSDsb7JhtfoGQb1/kLOy/ZNsc1jAjpteCtkVJCeX8OHZwoeoLUVwdja
	rbHP0gMvtJ/WUukhD3FZURwW+U7k44Z0q/b5NWi5SL8Sv5f5wFix8PPbfkRoY31W54sQ3Dhe3VE
	LljgRJ7y7wZvkxRkLq0PQ4bXNuvVfaj/YnuPcMh+cS6GQLD9vqkUcapWJoUceERiA+CW/2NEaUg
	OVT4pAo+qn0OhmRL8RNNbiCuM7tb7oQgwWSfbHTndYyvyllpSXc5uXp43WQozz5UGn68aKWoCie
	b+l6x3OvUqyoDWdtLfEv3dNeXoRvtbxZvbA+da2B5L/5rOHlOGad3a0lIUW0R8yM9J86g+rinrO
	FVyqD/7bwekKsPS13OHIbaxkP+rWKMITuvpw1Z4wmAsMUs3cK1bq98gSmh4AH2f4qkwpO+mn5Ie
	iXdnAl2przZZS6MDTzUeKIHctu30Yiytl5YF3/adFcSvN+oOctbU5NlGlsQz6KB9zkWUttMnxmE
	6TT7i6cTxP9GBcKkUBJvropQnahI9Ea34kqqVKpX6q5NqrhR1tO+AYUzieqy+XFI///krb2QZJV
	GDCkEgG0oG91JfpEPR7ztVKY3VWYXu3nLqEo=
X-Received: by 2002:adf:e007:0:20b0:4ef:88e1:cea2 with SMTP id ffacd0b85a97d-4ef88e1cf96mr3491307f8f.2.1797782760441;
        Sun, 20 Dec 2026 08:06:00 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd03dasm10251208f8f.55.2026.12.20.08.05.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:05:59 -0800 (PST)
Message-ID: <82057631-d47a-4d65-bcc3-08049c8b1d3a@gmail.com>
Date: Sun, 20 Dec 2026 18:05:56 +0200
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/23] arm64: dts: qcom: Add initial support for Camano
 and the OnePlus Nord CE 4
To: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Jassi Brar <jassisinghbrar@gmail.com>, Srinivas Kandagatla
 <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>,
 Guru Das Srinagesh <linux@gurudas.dev>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Krzysztof Kozlowski
 <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
 linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
 linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
 linux-mmc@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Aditya,

I tested v3 on a second SM7550 phone, the Motorola Edge 50 Pro, with a
board file on top of camano.dtsi (not posted yet) and your clk v2,
pinctrl v4, rpmhpd, interconnect v2, remoteproc v2 and UFS binding v3
series, on next-20261210.

It boots to a full userspace from UFS. GCC, RPMh clocks, TCSR, TLMM, PDC,
SMMU, IPCC, AOSS, SPMI, SCM, GPI DMA, both BWMONs, cpufreq-hw and both
TSENS blocks probe, all eight CPUs come up, USB 2.0 works in peripheral
mode, the four remoteprocs boot, and suspend to RAM with an RTC wake-up
after 30 s resumes cleanly. I did not test perf, QCE or ICE.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro

Two things I ran into on this phone. Neither is a bug on the OnePlus:

1. Node labels. The Motorola bootloader applies a Gunyah device tree
   overlay at boot that targets the labels "firmware" and "arch_timer",
   and it refuses to start the kernel if they are missing. camano.dtsi
   has both nodes without a label. Could you add them?

	firmware: firmware {
	arch_timer: timer {

   The overlay also expects the SCM node to be named "qcom_scm"; I keep
   that part in my board file.

2. Reserved memory. The stock Motorola memory map differs from
   camano.dtsi in three places:
     - ADSP: 0x2400000 in size on Motorola, 0x2900000 in camano.dtsi
     - camera: at 0x9e600000 on Motorola, 0xa1b00000 in camano.dtsi
     - rmtfs: allocated dynamically on Motorola, fixed at 0xd4a80000 in
       camano.dtsi
   I override adsp_mem from the board file and that works, so nothing
   needs to change for me. I mention it because these three look like
   vendor choices rather than SoC properties.

The test setup and this report were prepared with the help of an AI
coding assistant (Claude); the results are from the device.
