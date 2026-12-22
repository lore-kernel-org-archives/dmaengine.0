Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983251;
	b=WnYNjpXhMz1WQkdFgOD6KOPwTMi8K2g/AT1IoWmn26B+q5FkkrPPpBVR/H+mOAj2znAK
	 aGJFY+zXOSzdvdpBV0lSfG2icuY/t+g071R9lGoJTG4QUuJZUGz2YGAGtA6/qJa8//emZ
	 Pu2NZP/dHiziOzSdIHu6u6AL8oVH1WiO1JoANx42XC4jHzCJkLl3Ryqkat5b2VhvBOMEv
	 LseAYIUIKNTfA1gdsxar1usWS/Ttq+wR3n2h3e5XheFR7BeAarosJd+sLT2lfSI9qr5g9
	 SECQ15ltwMxUz+P/SmP2XUMnKLae+ChAvH771rKPRiG3qQEtsKe366P0Gzcn1sezW1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
	b=Z0Nc114AzzDsZUdzW1i0nOITeUL1FCz2h/DyKxA5XOd5YGX8mfa7ESkpvDtDvN65du+h
	 fI9IMxm8Gc02viii5XzenM/ne7DXXghpPBaVc+vcKekdljgBPlDSYSPkttCwysJkPZ/dn
	 xIzJahSGajKd8v/y49vxQfnoHvt6ZVswUuKDkess1DmLYXizkCvWbhiveeswsPZqBVQqY
	 HYIcMFNY0i9slA6NT3nqXOxHjpFP4RpgshWcrvqf5VzfiVb3YUZyg6ZfjZgM2uKo7Sa00
	 HSyHIYlJIpWDbB4aJH+puuBZS2OAR0gazPRes8//N7EWo/9Er7SlM+tujhib9ExGZAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKl9Xu9i;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26438606A33A
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 23:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26438606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKl9Xu9i
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb8ecdcbb8so852865e9.2
        for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 15:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983249; x=1798588049; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
        b=ZKl9Xu9i0/HRCoAf3McJCowek0D7us4BYn0DI0kHUbEtnvur+RfdaClnA3KQX3FvsD
         8aCFUDnWEPntfV5M3le7zVbj/TgZb2QYIgbvBfb7uhbdk1Nvq48wdpuX3IXyJSihKUiS
         V5/SUj2o4SAN7iakH788575c1m1osIVq8wJ0MqHvkH9kVEgxyHurS/25nDJGpi3R/0j2
         r2Fdyke9033NfQeyuHEQTzYq/BloNtsFkQnoyiJSTAn9Wsj5oElpnl+0caWYhh5v2v/I
         bENRrdhzk1qlN6DPdXMWR8tjJOnb51y7W5oBIgb1SJFllgK5jeFoWOqlui4SwTGEuWAB
         jwFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983249; x=1798588049;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
        b=DOVuZpPpXiQd1BYKx+a+uw2Fvr9dA+sy1fT+eNVex9El2J+gfedRXU0DKu1lqQBArj
         f/a+wAibCbpXYF9OzMTcSf/XGFY+wwXuylpYTLRRMas5TaUNIH/8MicZkoibSILhmKTq
         TN0byz77XHx45znqbQE7DW/XWBTOXGDy2jtEzTPNlsRwPlNsijOmS0mKmiUTeKALFmeO
         fz9JRgWWuybkQlIXOz3YSeHRwPHHL0RzF3ZoTOXBOA/PYGb8U5jqvQ0IaHfOMCkIrhy0
         lU9pXvo9W7oizK4cjbQbB2/s/BFk9o7VKYXSbfFUVPAS31KjShOxQg0RdsgeEMK9rHP6
         nnbg==
X-Forwarded-Encrypted: i=1; AL+hErFb9x4uYj3Y/cbWqkeIfWPa5LjGbQG54xOmSe7AAQ9hmm0BtcpRdceG3PfPoCgQEgi4scqabRcEhZs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdnctwkW412+nttWqenf6Snqd2Xbo4M6d2rCjGj7GF1KMnqhHF
	urHovK+MVucCyQ7YdOpVxwES1UTMkfqTstdeTobJ9/KRz2x0zgbQ03Kt
X-Gm-Gg: AZFdTZcyK46dVypN7VFIvrjb2zQOTZDRohv/Gy2sBBkOVfB7az9bmU37MyXvbMJzIm7
	yOwMhDrGpkffNeCclF3xh2XHFv8BIklnFmAVv4qSQCaMhqF5td2abodCNg6qi8fJKc2yAcAVRps
	bn+ADX7c54g8En4/M3qnGZhVhLAin3x3nDd+J9GMHQmLNO/ZmpMekyNUDz8Rl/g7OrL8dTgHjmj
	onGw3eOyrRBOh1y+Oh/9aQdRAOMAAk0l7SbhQBABb/Vuq5MlojESHmVAch9Ku63nOFa4tS7AVNF
	cF/L3gBs+v16DwsPNwKsPESGLznK9hJF58sewUisQRuRKjN4SIW0f+gMP6v8Y38HgW+ws3C0KF+
	jSpCaAy85/tjO1ZTvtyVQFwSkSR7VF7Mv447UkiIQeSlmHVL/rxxui/8ARKGGYbzva7JNe0pHSf
	EhvZ4Zr7ERmNvZdTsrEB+zKESKEuOYwhx7XCEwDcn2lIAUJq1Row0/TNVSXSu66GJvNUaPPCppC
	4YFH9ADvVwHeP1VtsA2BtXhE4FWuZtE7ReBqai9NskDCeqTFtG9rBbDNCEwrxxEgTo/67VSBGSu
	PzRgGZ3vBmm9cMnlR6OYn+QPgo6EL2d+EjUTWtaoA/nm21K3Yq51jWyX2td0G3d5dB8NOE5BNw8
	wMAlBR7VuXq20AsQ+aJtXk0awenoJIdzE+I8=
X-Received: by 2002:a05:600c:215a:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdcf8934bfmr45476535e9.1.1797983249311;
        Tue, 22 Dec 2026 15:47:29 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm327424765e9.6.2026.12.22.15.47.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 15:47:28 -0800 (PST)
Message-ID: <ccbd5541-f262-4da5-8ff5-0907f39978f9@gmail.com>
Date: Wed, 23 Dec 2026 01:47:24 +0200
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
Subject: Re: [PATCH v4 20/21] arm64: dts: qcom: Add initial Camano dtsi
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
 linux-mmc@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retested on a Motorola Edge 50 Pro (SM7550) with this series and the
clk v3 series on next-20261221, using a board file for this phone that
is not posted yet.

Boots to the root filesystem on UFS (HS gear 3, 2 lanes), USB2 gadget
at high speed, cpufreq, 28 thermal zones, ADSP and CDSP start at boot,
modem and WPSS start and stop, suspend to RAM with RTC wake. No
deferred probes. Not tested: display, GPU, audio, camera, Wi-Fi, modem
data, UFS inline crypto.

Tested-by: Andrei-Lucian Bogza <«redacted:secret-source»lucianbogza@gmail.com> # Motorola Edge 50 Pro

My earlier tag was meant for the dtsi and the driver patches. I did not
test the OnePlus Nord CE 4 board file (21/21)
