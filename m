Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829086;
	b=i9vTWCcdkoa3E4EYa4MLrSx/VI+3OwQbBDCfrRoSeJligoisgWOMYQ6VIxpqiVc62Cxz
	 YgiUyMFCcHkhAy4aQOwKoWRAYnmnyEhslJbJCUdCWhMWawO5GebePywwGwr6M7Mq/T6Oi
	 LdkXj7nmU3cdiEzyMy6daFI8dQQy0Zyl0OljZ5V7tJBnWOKu8Gvd2RoR2XHGbLtTxPHZv
	 Cmg1Mz91XL2OiYEQ3HZgnGJlWJmpaJPwrAw74HZb+Qw9Vx9c7YLHe7/zOUfMF9lmKhUSo
	 9UJVNftMwDP4UkIasViEhUtNbua0ouPsTVEsrty3BXE6BW7ZLDGaxOkaOVarYLjfNzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
	b=FGz+fdeL/e3NjEgQQ/BCfNADta8Q3pPlIYfmtdafXDWPf0SUhM+1ziJ1E/KfAsOn8s2s
	 YstrCph70mbOovitMfPJQPY4vHqlZpSPmW57jhWbzDLknNgTGXabwKbFHtvwfWB5gG23s
	 DGF4HdIbSANf+2koftt+gcQlHZ1rBGsHFfMGS633dEVWIWYLkqTbG22upQU2Ak57cnEt2
	 6G76JV+5SdxYZsHoouW3rbVwtsiaIPntilNJ3zckznHQCLUJ04u1xpuoTdhmz4F8/W4NJ
	 jROQtOesYSqX3+mcz3wLkfxmTHH9yF911QuaFyWgB/V7dp4QPdUNuMb1r6hkSCzjnbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R3cYDJg9;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2436606A338
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 04:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2436606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R3cYDJg9
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa42d64daso2286204eec.0
        for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 20:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797829085; x=1798433885; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
        b=R3cYDJg9knYkwhEqTlJbeLvn7f9XtaJAT06ww7iWyT09AV45/6/QSWo8jkmOo+Cw57
         NVQROwWLxwGjXgj6o9pXTxpQ+sK7rQKSpKJyaiTHvRY57xYN4AfJYiUgGfc6v1E+0aje
         +zIyXBxkS2EW22gsTTrxcJ9BHeIjHJafQL4ONaF9YHHH4xpo7XSjkpqZCHr1tzmtMfg1
         VXOG0hDe5VqQy6YDL4AYAAO3q1o12jlsORUhlKcPIqUtoG9EaHw/u0hU4M5609CvXURc
         dCbzPycRsGo1OdNYZ5PjwIZbmLVHVaNbH3YyNXRBpg8deEqzpd0B+qXtlMPN+jMvt7og
         HghA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829085; x=1798433885;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
        b=MZP/Cha3n+l7SRE3+sX+zXwwrm6cSdJOd2ffG78kH6WvlmOC9ap+fv+nJByIhrwok7
         6IRLzvoqkouWJm1mER98qp5QbfLuZj9ZZ3VP5J2BKTowFyH3HBeqlsWCWelTcHchoiVh
         ldufvkKyylnOLek/QiXgfkWYpFsSWGTAd+ZW5CMmyDNYkOAmTk29DhKfXf4nzp+AT+Yh
         D420ZFvCe9p0BJX8L1uJd7t3+20ZAfFqUD1B75+0xLbMN8N0JYdrhio0Rfxq5F7mdQ5u
         rrfzcuGrZAVdkz5sNk0O3xal3kz/5M/GEpI4CnGEXUE/zo+OXbNywdikr2kbqItVfv4A
         ZolQ==
X-Forwarded-Encrypted: i=1; AL+hErFlnTY/DESELB1/0aNC9HFo5Qzu7584Ket6qB4bDEzvnh4pdHXp5uXXO3hLDNz/H9HcPsVVdnwFlvs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMGfVnbVsl23FGuHOMqQUKpjh5Ynvo9tSSIyKs3UXRCzr03P6i
	SSwRw5FkIzQ8pe+GKL4f1zH81y+NMvp5WBYwTaIzqaY/YPLYkbW9AGxs7twHavVdXDZRs3OjfIJ
	C4MOh5gQ=
X-Gm-Gg: AZFdTZfApkOyJ2MRaFJpgJ+6h2Lu6Fa/QZcwLI3H4Rla2YsXJOv6RPxSW6kIv3aE9j5
	Rm+EwVLVuWDul6lgFE4r59N7HGzXwpKKUaPtQ2tT/M7rLfAvO+TzKTm064Cqi9tQEn8PZKFn2PG
	tgc0a/Z2xBMxRH/V09lqFaHj1rnmj3FBwHu19D1MiFv5JmoNBrsoKlgy88zMTY89k6EWCRyd0tC
	T6jtHucNXZVFkgHvdnFRqjCMbcAXV3dPEqkYMwbU9vbz0sQnSb/oSlI84t3mGAs9UjDh2Fv9FLA
	+xvHuQYXj9eLBY9sm+S7tU9t2gG8T1NYbCaEIGt+/hcz2Wm1Hc7g3YFcwqAl368yykt14aEfyc6
	qqOYyro3c4vsQmNfrxJcDnMp+kH/n+Wk60ed07bWCihicFkw9by63V7dok6+Yj/zXuUbV8fJAvZ
	3D3JvjlYMvXhZCvYYSNnPAkT8QFEzGQAqILMQFE21SxFZq0yIomXHFDZ2HCQQb4XD2iRRxxgRwM
	GQcVh+9EvvxUt8KoTnmnFmxVokx1Z25TfCBXXSRpqRaBKqi2h/d7fJa75oR1OIBEeCXz6odyRTp
	BkfP4LEFO2t/ZXwBgusVk+NoICb0gsUUROQ3TUIX27i7BZH5Wsiq
X-Received: by 2002:a05:7300:4354:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38a9cfe6483mr8925559eec.5.1797829084620;
        Sun, 20 Dec 2026 20:58:04 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm20812073eec.3.2026.12.20.20.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:58:03 -0800 (PST)
Date: Mon, 21 Dec 2026 10:28:01 +0530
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
Message-ID: <ayix2UJqNtlvZtYL@vireshk-B250M-D3H>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
 <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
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
In-Reply-To: <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>

On 21-12-26, 09:53, Viresh Kumar wrote:
> On 18-12-26, 12:25, Aditya Choudhury wrote:
> > Document the CPUFREQ Hardware on the Camano SoC.
> > 
> > Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> > ---
> >  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
> >  1 file changed, 2 insertions(+)
> 
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

Ignore that.. Applied now. Thanks.

-- 
viresh
