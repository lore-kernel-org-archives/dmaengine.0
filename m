Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826990;
	b=dDPcnX2lLMk8K1rLw1g4hu2FWs6N9p/trHFtk8azM8BELuu0paYd+kPtat27z8T2azjQ
	 1ebWrXXAYbJR9jaYeQF+BYZZQ1U4NCDRKO+VQsIl9SLvQtssi72OMRCj6VIypiBNXCs0L
	 rJYg03MpQ/lf844VM41Vni4z94zL/Pe2lEO/YF3iONtYqk0vw15/u8MRWW+XY54lApNvk
	 2d6OtuB279GhuGwGmjuthsBNhrdeWzT58TxRkoGG5Y9bo1718rFUyn+f+WUJEPWn3Z9n+
	 DhcUNtzCfhDuiuCHBrZ+sFCSnpx1mEcJK5DnhESJe+Kf/cPjI1S5zPfdoNuxb/rYE0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
	b=zJKuy+3fZdtFv9wCKEgh2vg20VqmxNlNgL/zTo6KxpwRqrrqwTt5ozynu84OKz6rh3un
	 /OxfwmszoUE1Q+d23dwBNV6c3UywjJBq8aG7DGHPYPRZ8/mkxcMHbQR3n/IW/3BpsbhqK
	 B49nKfgCORhlPXnDaDO4KNPGBrnlRxlX678M0+v7oEM+as4wFw7GMKLjyxn+alOq+3AGn
	 zw/Lb+zjQdBrbxiPKc0rTM2hq9jzr65gPDOWGmh+KqX4ElNeyM2AxmYTEWiNO8dJAwK02
	 06Izro0a2XkkoqPv2oyoleACRunsIjix6M1ZDviux1TYS7MrC9R1UZuYd1wU1GoQs8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="swQE/qrw";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4482606A333
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 04:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4482606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=swQE/qrw
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so8074461eec.1
        for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 20:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797826989; x=1798431789; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
        b=swQE/qrw0EOXUStq30ePXzwrGVl+ylcF6qkUXXuMtEZUf69mjGlxpE5/DwGyAcTFMG
         qrXu1HjOtrmuSOSwoSQvPnDU34RjcD3jq8HBunJ2lG3+nlPiEteRfCeeQUj8nrynsWqv
         4eOwyHDK3+2KgKtlWcStwb8JfWFudym41obuaW9lEBV0FilmoNxoVz3UG3c/KRGG6et+
         pxhu1HHuJFnLW5t6eTo+q/CWZxurAM1oJ62lohmH6ajniC2cnq8/narFNnW3VRwhKIhm
         CNjcxp+xZIn4Y/O3C2nZNK991NaPIA4q/wnm2ixkbcae6THZWkXkRUO3fR7uW+4wkATA
         eTuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826989; x=1798431789;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
        b=RacRKLd+eEvSV5JUmD4sq8Gu2eT9R/horVOHZf36iYoIBtXxGNFl/OE3cxigu1N0QX
         ZHm/WQF755OpOUznu7GzTzYcgGkgO9nGTqL7NhaL7T83aue1CAEVmwD7yTZbuBZUahEm
         CGWRVAK8FBD9oiBd1ZcyVdJYn8U6rVeHC7EfJijvwpjCUS7SnDHAP1ifJdzpenjd59eK
         ykJs48Qt6ZqGIJFK8e8AHIl8wgX7A43TlJRiq+fizHRaiLKejkr2uAL2197v4uQ5g7k1
         T/QgjzNbXMd1B8wa+8RjfQALFEuDsaDtlGaP/4SNKUf4mpYx3Koga0M6RyjhwtKzTrkf
         C1ZA==
X-Forwarded-Encrypted: i=1; AL+hErEWx/CH4Rwwb6/AEg8YfnNOPv3ZmYsfOafbJorDNh3artQ1MI9XURxJ5wE/Xajzhln1JzsVvviaq3k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFY5IXWGBBQbaB1EiyItpjHLeDjFHqOT7Rb7PLMeUe4MY6XXUqr
	erh1VuBX/FWHXkwphLtdN6ZSDcKKzrIzczqg/yo3C11mq7F5/rd9p0Wud5VlPcOqADI=
X-Gm-Gg: AZFdTZcXBTIyHJku4UXznX/j1Uw+IFVgkLUE0cCVxOJ4PQ1l4LKebO6EzNissesZo2U
	Ufj2WJObIBkIo9L6rYRdcFHwH0ZuWd5o5pWkofAyQeH2eXzhnf9hx0i6dpRjLQ4yyJ/eRuRET/O
	U4/UHMJzqU/OC6qUpYVZZWWcTvZXZb026qDhuWApz47V+JJOvsdlV6FbcCvMQBED1ujJEEBc7kQ
	VjlKDY01sE1vUuYD39c4bqJNz2SQyn0Kf/qYr/L3hrQAn/jhOHilHappUc5L+lJP0Uvx/C0BtTI
	KjVTTXt/G6Mpm0cy6x1QkFXo2OCiz3U75CQxaR8PyZvVt/y4bqNrrrTi/YfKYK+FDk6zBfX4O9t
	2rliBZS45NYPnKyf14/NfKz1yM9tt1Hw1yIe4RDyOW5EZ7CgVTX88Nrgk22c7Zqh9X1iB0F5Nvq
	nn8W8RJk1Ss9CyjVmIU7p56sqiHUUqLqQ+sG8hiR3bMWnqD+ObFWByiIe3Th540D8o9hKsCL6hm
	+CYtevB6MkeiWXbEZAHy1IxESm4cH5ZLCKFgimlX3dRmvrfQMQP0TGoy9nSu7mhGet0VON6rWY/
	efQpiejiIHtceyNApH/KPwzFCj2gkuzwYdrq1tDf6s0l/eFfj4E=
X-Received: by 2002:a05:7300:6da6:b0:38a:b193:6151 with SMTP id 5a478bee46e88-38ab1936342mr5068018eec.9.1797826988431;
        Sun, 20 Dec 2026 20:23:08 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm20587670eec.17.2026.12.20.20.23.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:23:07 -0800 (PST)
Date: Mon, 21 Dec 2026 09:53:05 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Frank Li <Frank.Li@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
	linux-mmc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 14/23] dt-bindings: cpufreq: qcom-hw: document Camano
 CPUFREQ Hardware
Message-ID: <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>

On 18-12-26, 12:25, Aditya Choudhury wrote:
> Document the CPUFREQ Hardware on the Camano SoC.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
