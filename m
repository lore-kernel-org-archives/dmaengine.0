Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337946;
	b=czwIMjKLLkBV2/EEJii5Vo5wytRW4xX9BFG5OXHTtuJXAbTtA/G0BKPMkVw/yCUNxeia
	 QHl7COWzNSI2U4goDrSZyY1qVSwaYtRNsfycJ04maMzQOnXWT3oWbpwpcUFQIl8nHDKxY
	 Excf3NlW4g3KkK3OsfzG6ZhDrLKgr2SqVhXis3iYpW4PTqCjc3Cbad8jRdJSqMKvVnFPp
	 6yT1eMsR6CrmfuQHYM0G5B/ZJ0UQhGuEWpIPdwzZul2QtLhxNc93tf9YotFNY/tGYelXD
	 TN5h+UwElyEdQfZAsYWctDCNbtOWmYUejUcaSR9l+9wEuRm8UD9SpTNiua0rHCVTpKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337946;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
	b=ZrK2goT2vzHxrbIpM/iObIeZc3VDylap/Cb5KBWOoxMImEgzgKubCN2HQTN0J31K/wwW
	 9BEpo9X6E71B/vQ8Fj72uMf65OQynsa0uzLTjvSHUwavVYa9/RQiKwxJIEQ010JbO3D3S
	 CyStIIkrJCinW0fqQndnEf3PtXS2hFe+QqktWSA6kkAs+gVDvamBxkmPokI1feolT+4dm
	 hfQUy+evf0uPX8fsSbDkwxY3fTzs4OI/dkDlPQqcrByfFzypSwiu3HxUhxmWFh1KlJeyO
	 E3gA+umxoqTc/B0ahaTY901zU0McoWfNWr00rweg7JPJ4e1hz8UJJiEWRjS36BFqg2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkBtM9K1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aQCk4eQ1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07661606A324
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 12:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07661606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkBtM9K1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aQCk4eQ1
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8ocFr3215756
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 12:32:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=jisOBsymOmWfueR91NVJcgK2
	g9PGVKffGZMmZe1GsZQ=; b=MkBtM9K1HN0KwcIaIOhts5wpl44vDRmZIzbpOdfN
	sOlP8dHuvCH5W5KQhbzR+Fu74qr33UAe3ieZPr6fLvwfJyhHqTc3tK1btIg1zWL6
	adqZr/8tdJvw1XJPLBta9g0ipxCcoymxkuo7YRg3xGDSM2/iVMp18ZCul9OQyxcG
	qlFqF8F+BT9FBliK4qpnzwzfDFEii72or4KZuUYVuMr3QT11L8E+M1I0mXEdzDlp
	6+6DoM6N/3VRdAX/Ir2vTVnZhwGlHLsz8g+5Rvx9HCXv9CBQuLMO3wMVTi6bN/L9
	M5VMvGpKXCD5NLL4OAqwXJGrn4R9+XIn+PM0ew4hQzOppA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gucbf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 12:32:25 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f016f59024so187892e0c.3
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 04:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337944; x=1797942744; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
        b=aQCk4eQ1DPUWt4CR4nNMJF7BjL/2rz8lyk4jtB2EO3NEIHZ/x/V/rlFKBxC4Rwc3BE
         Iukb21gly2aosFyh5b9Lt7NuXIGc7xo/pC0ZZp80eRYxwoUYJ2zjOc2JDUaKprfGJ0VD
         lPwpp/L8HmpvBORJsOn3Oz+PFGBMohH//F2VZ3YHnOmiCHjY+wXrfovp3p1IrF0v7mqf
         N7s/9N3rTRJjC4iilU9JezjQGFpHczA5/OKBUAbCKxMv2YpZZEDVVTahCSORonMvbK2/
         o2KhdfgncYJFWSzrjQDLYjwJ5aYtETAT0Jt+VSqWeYz3bqBZ36CxttZTbVwCAeY/S6LO
         LS+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337944; x=1797942744;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
        b=Rh3W4tvLjhpYGKPufDuhci2XQcY5lbjYbni+M38pIuBUkk5OTFoau2RxkgziwhPTrw
         FEYQ2A04JuOLa/vQbp9+M8+qOgoFIr36TJ1+/9kYEDDqorC7Lt9Ne0hacObVnx4uSoVT
         TA0tyFopzCykTtT2xdSSz3TVTk2IP2fm0HMfLEfVhQ0X83W3xsb2U9mJ9kcq+ks/RVNR
         IsjcLaDRWze6h5iwcK2egZasaqR5MdDdDfVRLI0uEqvoWs+afOpeH4aTVbRJY2ls38mw
         Vrt9Eg9mQHdJmB9yQfZmHyoNjOGow5RaypKfakePH7Z4wG3yUnY0n/lQMq9+cIPsPlso
         Stxg==
X-Forwarded-Encrypted: i=1; AL+hErG+wxz8NUAE+71pOg6ShcZlSTGmm2LP+0uuMHRCGK7ypFK8IFo1ZvATpdK/YKEJWxxWQ1sf30FH9Y4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7s7bCyxDyvCOmfzoKDFvSSp0Lb0Ml1rYuG+bfzsk1HS+xmy3J
	Gzw28vfoiL/aAoEH/0QgwDuFKxNeqZCVEg5IC67fZMI3AAi+ZA75zuQ9X/PbQQoy/p7ZARtPITm
	Q2r1iFJC2WuPgqeCIovSCfRJ4g3WMRmA4lh2ihne6qyX3d/lJkYDv5I8cU6kOviU=
X-Gm-Gg: AZFdTZe6JL2fa8EADcPeCtHU9yYTqt7NbSsrFhkJwCevI4UX86fxe5i+IE/iUu+17XU
	Xn+tPmvEsaR+5bPpqRfE9JsMumpz6PIBOFDh6xxVNOcM8QvXwAxRmb7BeMYE6By1vwlqwa3mVrg
	R69A+s17K47sxmhhqoNcw5Savsr90ja4yYDV4cd9Y9JTPfU+qenpn2ND3PZcEhxonEv//c1XO9Z
	lrHXOmY4VVLAqP8Tou1Bj/pbI3Rw2kTSRvdxE50a/b2wBMdCjQwDP0DtcqNzWOGhp+3QH7l55nM
	wwRDNUmWS/7CkQUr+OORev9gg9YpiPfxOlYV4S3/5VLq+Cr2FR5wSO+yyL3RSunG3Tn5e/80I3d
	GqsTUvn0KXs0ZqO7Ym7SAwoRnRV7y1T7+dLhd2G9QO+JAUu4gpnQSezkTvrL7zf6f8iZkNg2Ycg
	==
X-Received: by 2002:a05:6122:50c:b0:5c8:46e3:ec57 with SMTP id 71dfb90a1353d-5f1800a4f62mr4152264e0c.1.1797337944100;
        Tue, 15 Dec 2026 04:32:24 -0800 (PST)
X-Received: by 2002:a05:6122:50c:b0:5c8:46e3:ec57 with SMTP id 71dfb90a1353d-5f1800a4f62mr4152226e0c.1.1797337943508;
        Tue, 15 Dec 2026 04:32:23 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b17sm3695339f8f.10.2026.12.15.04.32.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:22 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:19 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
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
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
Subject: Re: [PATCH v2 02/22] soc: qcom: pd-mapper: Add support for Camano
Message-ID: <njofoi5kfadenksoiz3bfov7qjsy42fsjmxsdywivtpneilpjc@oqbbersdvuef>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-2-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-2-05cf157bf454@inferno0230.in>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX12dUF6P/NHnF
 K8s9pYOvmAMaNp6QFaZasnQPvyG9D3EqiBMcdU1JIeTmVmwfWosDerFdRCoguDQYbVd4+fo+SkL
 bMhCkrq0PkqEPJWK9cAeh2IUBToFpcU=
X-Proofpoint-ORIG-GUID: lursY4TieqGnvHYLMhJ5mB6rhjVhhOV3
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b213359 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=pcp_vEgg3rxU9ewbONEA:9 a=CjuIK1q_8ugA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-GUID: lursY4TieqGnvHYLMhJ5mB6rhjVhhOV3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX1GFxa4FuH4nF
 ORpzXIQhFNlpkel/LfGgyZphRfRdEDtkxounvLHrU8x+tzvhzpl2yuFTJHrkoq0Pk66Pi7e2mSA
 hQvODsFZ0rhbE1dNkAim08UE5/Fly0GghKf1SZdOTVmPXejsJpg5o8Y/SMp37/2Zpw3OzRc3E75
 HQooZZeM2ahlFGxZ0OaigFM+mTqndV7e6yttUJh2Gv1+7Wt1RNXr6K1UR36CNhBNC5GtGJI43/1
 RozHI0DfyQ+g69Y2KVrpyhV1HqNLiHumfwLt6UtqXb1NuUBS5kvg5i6Ge8TdAK/AIReUhbVN7Ag
 s4qhlHHz1maK/hvqVIyHvbZ7lB45xzTfst7gwUPX+/PCVlBtp9AXKCuTdhRonpbmpvTcI509ZbF
 3pmmg9wWrC4l9ACLF213JDpH0fYiRw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 spamscore=0
 adultscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150049

On 26-12-14 11:06:20, Aditya Choudhury wrote:
> Add support for the Qualcomm Camano SoC to the protection domain mapper.
> 
> It has the same exact protection domain configuration as SM8550 SoC,
> so reuse that.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
