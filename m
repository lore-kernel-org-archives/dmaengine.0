Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337979;
	b=oI9rwTlOY1/tBYlWRoAlJgFrlSTjAeKSTzpiL5/z4E8HCNRKQyLEUYaRJzqAG9GAu6ma
	 fY0CrfFTAUoGCTFrTH0KXVuoxFqrjZSt4bhOY4XFe9lQqHzBQIkIN6hE+Lr8lwYBEDob6
	 Ps/GLiiJUUXvf4a/YoHvhzgkvaH4b9ZXvXxgSvQ2zKILcKHSFYB8MUmGIMef+uaRqZlxW
	 e74V7NHOA2hos+zl1Ngn1wkNJjgobxZN2p3kjRC5pi+rYFJkjjFHsEKvn1VTTcUKqXI6z
	 GP/z+z/M8WmmdpeWpVS7fPjDqTH38BZnc+7jr/a/Yt+lwjlRWIKCM6b7uwxRkBsQtVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337979;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
	b=tikU13SLgNyk4ooewuv8mB6vkD6S1Izd4oeBr9P8l+g2iHC3gedVnQBQ6JXKAGU1BfYz
	 7WpkRbMAJl5+bJSwa0CJnE3CLXsO+IIb699sfqHUs9KyG9KZrMxGIwID8eupy24yNE+2s
	 DcyuXJdeCGnneeohX38X6te5BZTmp3kD4O1EI6AdujNgxgV+DA8dIYm1oMcXnGO6Tin0C
	 PQRH0VDp3tBFeqhS13XNHqFg2/Zi1GAwtVUB3X0Ak2OjILuF9dxznDnk392pqctoXUnGR
	 Ok2416qx6Sn4e8cLn5A6r42e/4HOWpNzqyg1780plMJEdt1WZwEDJCHw49X7hanMzSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="H23YTIR/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQT3Q0Tq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78AA0606A322
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 12:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78AA0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H23YTIR/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQT3Q0Tq
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8ocFv3215756
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 12:32:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+O8fHpVASKETdW7FIUqRngjL
	gFYD6K/LjrtATzwU24g=; b=H23YTIR/AzLel2hHTrmIpVEs9HGo+FPlnJv5cWip
	mg5Xia53RBFGIR23sdYDzhGnATdZT/XB9ThQ/6w+tOTwX81ALtSjzrA0tWls7s7n
	gDArSF6JwlrguP8jY3bWzeI6WuYz8L0oNI/aT/IezKDcpe1LA11DatR0ZElOMk5D
	2q4WkWKejUfTz0nPIExw7CBglQsmAbW8zuJ89lzZaey0QhDxNQGEGUXueCv+eWlC
	CDB17qAzSsNTkXiMkS3GBF8axsbhau7ycapFcGKnXdlkCdow/FrBHwQwSsrODp14
	ImguY1q1XtbDPjE7uamZqVmHebvrkRv6CgKLSIU3Ewnspg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gucds-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 12:32:59 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc36b97a77so95437137.0
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 04:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337978; x=1797942778; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
        b=MQT3Q0TqGqypxYEdXjUWXyzHTjNp6mCveDgkMEpjI7vMWzY7xrO2yss+nX/yshviMe
         RrnMRc8oTtAlKfOFm2vAd2lM4Q6D2Czcz/4tSFsvhYi7NLSaM8GWKjluOo16JJIWCZVN
         /flif5UvGw7lrb8YPLq7Wrj8kPLoC7s5TEpnzTryyrp6LkQyKbYBEzYng2omW77uK7sF
         kJul2+tyHTpZN3Mr9n+pFHN4VJSs5Fg+nP2+ZAYqTFfW/J7XiKmOmtjm65ODrpW3IU1r
         Qs/CkB8IQS1jSDmn+gq2KSixNvxrW6J9+UuUG3mtr5QnCRsO9oLZ590m+ozSiyUpQ3w2
         8PHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337978; x=1797942778;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
        b=VnFT2Uk0z9xUOAnfZW5XBgPMwVF5sL0VGpgEaq5Kia+5vAhR54nX1/4ZztBy/0fO1I
         NAMVx0LDQelKg87DeuG/+mctHXGw6VyRFX2po1H5Msit1gzLE7WZykmAqXzE7YV3FNrJ
         x/C/xxtTGDWH7L4ETKIxJG9eA3Rd/6NYbF2tQIg0JvXUdTyOXrn4A1w8GYZSUaUAUN7t
         N8ogjhR8ttTiIMb+m15SnOhp+7LoExX8QvUc00L9bAtrJnll24laDEyS+ZNIGi/6oVau
         Sjxi1x5Ypq2jcUD7OZPMMOMHbVBEiV2NZfaLYcZctjSMrUc4z1cufP3ZjBLwc/O8AfPz
         1Fbw==
X-Forwarded-Encrypted: i=1; AL+hErFHHeURCXaWtyjNzpv9R5kWVdut+GsHVzCLhvL/ATS6IiCGL7Y4/7gdCvrc6/DQ9n0PpFBcXWlMyMo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3h3X+zT0Ju2Rt7W4Gyhvevhk1+5lvbqcEt1zsG8bFu8VYTZCr
	y4qqyYJUDMVgEf5PPpBmlH8knyjHDn9k3ZYw7zIVHhy4b6J9hMCdEmEim/+9Zgc6AuSGdugcD7C
	dth5Yp2+veJSJOm3XhA//bQmu0iJNd35ZASrlGcpJwtGDM3BJF6W5sdJioWDZL60=
X-Gm-Gg: AZFdTZeggSinBlJJI4jEfQO+5u42iPZ9/SPXf2UHS0CFwTsAOpRXdcWw3jJXJF0DOJZ
	TbvtemFF+VPbCEwj+mqs65ybWKPI8wVbPF8CuI6HygY2FIR15OxMxQ1lz4b1+0Lzftn0SZbTRNx
	qCIXCr+BfZMKJI2qAD6kZQIYe/Rp0NPGYhNbRWDe/pApWMf9+3rXYytMyAvz3eiyYbTPJ2cG+fP
	cnitSzGR+M0anDgH4ocE/uoI6Lpv0RNIPN0akPMAkjNJlsfoJuFNyjDsY26jybWXAngYPji63AZ
	2ezvhVsNfUpLeOrh28ovIb6uSqb1vcp15vwhUfoUSnrUmPjGTrWZILCFZtdxxVmqN456wsafRN4
	Qu+4ZWAaiEJYQ72RmKmZJ3oATv+nBB9hEwib3j7P4LBRZdi5e2+P5fXFpZAQ2HcsF+VCaGv2llg
	==
X-Received: by 2002:a05:6102:578c:b0:7cc:95ed:3147 with SMTP id ada2fe7eead31-7db8e181b37mr4454344137.34.1797337977776;
        Tue, 15 Dec 2026 04:32:57 -0800 (PST)
X-Received: by 2002:a05:6102:578c:b0:7cc:95ed:3147 with SMTP id ada2fe7eead31-7db8e181b37mr4454323137.34.1797337977181;
        Tue, 15 Dec 2026 04:32:57 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5815sm3299426f8f.24.2026.12.15.04.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:56 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:54 +0200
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
Subject: Re: [PATCH v2 01/22] soc: qcom: socinfo: Add SoC ID for SM7550
Message-ID: <gknv6okhmi5cxkaghinwfzbqhhp3q4zob6vxjskm23c2qgutpl@3d3zn5uksqau>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX/Y29cZJoe685
 pIHHdbHMqgi+EdV+A8hBEHv35w0Hi9qeRzILfKbVhfvkaTZIUEeja53tbyJfLyHR2IhJVjUEBH6
 8fzk8BfbA+UyVGLIYb2MhMn8zL9xyzc=
X-Proofpoint-ORIG-GUID: SdrV_UtSblBgEmJ7_3iWx1qXlSD2H_9U
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b21337b cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=e_63XvbMukAsnnsCD6UA:9 a=CjuIK1q_8ugA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: SdrV_UtSblBgEmJ7_3iWx1qXlSD2H_9U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX+EwmqYaQN6tr
 pKAf25HuUauuJ+WjTJgrg+Gc9xe/lUk5Uj9f+x5Pkvrv5wzctt5PvNDumOcH1mxQekpHM65Dq1t
 V4DZB66K4nxrZk3x8/wpaalgi7hmiD/jx/KnjMAWs6AZWy5p0rlzswh/mXASPPfKnAJmtvMJm8a
 /A0X1Ag4f8TpmF3AYUrGKKnjCCpLnf/JTUTwnxT09Uj80lMTNLfEEO0Qgo3Dl9Jm4eEy2ePWIR4
 GH2WVGoYZSTY7drz2sWdT1vq3D6DYPFHZqhRvjk3JDz8WVoiaSty3qrzZooCvnl8ExPLonWtGO+
 YJE+3OZWz/wlXPf6a78+y1ehQcBYOsCn2OAyr5dH/xvJHAMYmOuRtbOqsXSb5c9okcROAiNudbH
 mIQMONnI3r2D6C41v1w3xX5WH8icnw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 spamscore=0
 adultscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150049

On 26-12-14 11:06:19, Aditya Choudhury wrote:
> Add SoC ID for Qualcomm SM7550 which represents the Camano platform.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
