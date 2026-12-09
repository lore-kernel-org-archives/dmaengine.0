Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828939;
	b=O1T8smLJOcdzGzrtrUsEf39KHxW8PIVxf7e37jSVvSvUNfZ+2YO450r2LLOW0ACO1ua3
	 WqxOdVpORKcBEjA8yvQT56hBgeWyhf1JX9uJYtG+4VuScWhaJSv3am6JSGKV+W9hmbu9v
	 PypZeYiJK2lT+ZoVjDHnSNI0/L0ruGSTgGKlgOEDfhT1E95w3a+/OkrVL+39PKVep+MLO
	 88ljtYO8cLEk1M0m8c+hc3hmTheN/ZRB+irzej7flFdkdHjoe9DoQtASKsbME8xaD0/j8
	 FlannSip2jfl+QcHVjfRGJgXaTG0MVebZHWJ9Gj8OMZMT8Fnwe02DFNTrlmtpSHhJmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828939;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fUKRoroBP+Q7HnlwLo/1oh/BrH+o6guK56jhm/XVaUU=;
	b=2LLDQGeycBkl3xTnKGEcCvSNmNJ24Qow6NAek76+PIJ2jCLYyKNjLYSUJpXC3ak18T+Q
	 Uvt72QLhItgUPnFK4hlHCnhGQdkN2uQwK54JaLlqDZFTk8cr/HxGgms0EmzYR0KMN/A2F
	 rJgv+nwKFg5U9mAUXo91zfOUDvodNPFR4sGus9N3ZNs1ih2yAZIbbLflzYKug7hJXanJF
	 2zMY8frMYhyrknNTlGo7WjZxqe1Fg/nLnIW/j0qQ0UhbQoYAnm7M6pTJRKrQaD553UZKJ
	 HvtKa1qZ6b8RmQcbv5NYDwTCSuBzJQgBmJluGj4+68XhPkrrumwFr+p5mAGo6MeTB5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U0p7FuB5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UANrTN/Q";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5686606A33B
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 15:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5686606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U0p7FuB5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UANrTN/Q
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASRcm3665740
	for <dmaengine@vger.kernel.org>; Wed, 9 Dec 2026 15:08:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fUKRoroBP+Q7HnlwLo/1oh/BrH+o6guK56jhm/XVaUU=; b=U0p7FuB5u9DckdL+
	iy66tuKC9kJGesnTNbFBhPKS4VbJ3qnbYtujRbLmcckMKsbfuOC6ljiPVsi8F+gV
	jEaXvXk4/hSP2dDgCzpHvfR9/I07CMuO+Cm+1E77i09/k8Slya96jpWxwZtUCVX/
	JQ8gR3+f7Z4JxQB13mSmv/+DeIr8EbUK/+lBg6dI8uygFOxdd1GhHhAL0o7yID7z
	g5tKsBn3xF0jzXoWFxO5aIDiaEinpYGQmnu0AhEcw/zfscx91koGL6quds8t7jUA
	i+GwHJq7grbvC6bU1PVJJMppYcdyKo7z3qyaZzM7tb61angE3G/etlfO2Rg7FmQT
	yDasuQ==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab7qm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 15:08:57 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-6798fd97f3aso1815725d50.1
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 07:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828937; x=1797433737; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fUKRoroBP+Q7HnlwLo/1oh/BrH+o6guK56jhm/XVaUU=;
        b=UANrTN/QpoEcdPB6XuYHBE+eqFAxGbZ3IO8GdqzanBIeSZyT6rQ8j5t5fjGsTSVzCp
         2jvMaUZNWpWgdij5aMuaEeMLV5oAxS1/B7j1R9TfYX/5rCFM/6hGklrzLpr8/5Sy+0Eh
         GcBFVtcnnIIMZadmamXyxgbAwyXCIcuq2SPbTEdeRtelNi0TM1F/EHzgaTyGR3C0uRVh
         EoLLR+oNkD0gBJlTsCMVDDe+8KJxWGOlhxewXXGbreKpVPeeBqvT1jk+Rq1ACZKlH4tV
         8S55lHwnLquIPuRd1iD+F/IPgJQaMvlXEv6xrpNHAIsaqTGADL6X0udHoSzCKEgPZ4Tz
         KUrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828937; x=1797433737;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fUKRoroBP+Q7HnlwLo/1oh/BrH+o6guK56jhm/XVaUU=;
        b=2gGEAYiyvlw9/mRqsc1KElIfc6KaGK1F4UrTCWvhdHnircwZnIc+CGhybD1tOzYZPl
         d8LdXHth70Zp4lig4Utttw4vAbGALA/EkdI14n2rQPGmPl8Accxy1o5elACJqNou8YRo
         iQwE5AHPxIHS1Kyz2s0T5DdvhYnZ+HrI0ycZ0TcHIt0BYIuFoosC3hA57MmLMSVSSEV9
         Qwy4wt75WGTWBq7SFnGuQjW6P/S9E+SRBCAJ5FUm705/Fi24p7FaaGmlwoXDKyUSGFu9
         OeAY2qaJXtqwZNn6bztr1tIrEKFvlDbc2t1qqc7C+pidTdahua+uxYTxr+aig5tLusut
         rmCA==
X-Gm-Message-State: APuU4Z/uEHCChkSr5w4xxpJayF696OQiJGR9nJTFvVTWtjOqSP2g5MIo
	XlkhtySjtg3aTw2tJsEYdCjmbRH3rT3kXKFfBLGmjIP5gxy+v5FL76pKpfxIUd174pdDbqTdxYw
	dEFlsQHEKA3yqb7DCRGXAwmiYB9JpMJ5Au7H9e6od1Jl1ncxCq7GVL78MkyvBK6Y=
X-Gm-Gg: AZFdTZeLAT0tekq3E8Qaujgz8rhBWZdc394kSVFWjAxUrFGkfvZXWGIKcyiMoTKbqst
	bosu0ofyRuzIPl+Sl47/WckpcpOIAP2HYWBqfjmfPighbhKmRDkEmBvu8KzvNSR4IQMt02QS5Wu
	qNVtA++WMxyb7W1PRVgjw1F90zYQvfcr+suFJpV46x+Fl23twZWJwRRUvqLwvB+EG5JTwHslU8e
	vu4QU3/H7R9WdyvLpeMcM5hNPRcGytcif4cI267AHINDcxlzPKONt94TsW69Hxo6U45VLpbqmNk
	KrzDJngOALrjG3wn2A7K6LuKX3Mt7VJg69OIufUF6xzHnOGrBcA5Qn+qVOdziBIpIhM/OxFsYzD
	NP2KBN7Zxcpy2Es9fYlzHo7F3Ta9HA6SJ7LqCsXJcx3EVkLZ1puWyWw3b8iCWF2W7YV8PYeoTdB
	MlCduwbCIYCYJSK2f+wKefZRCA38IJlpFxfaZGwbpN6iF0oGWzXW7meGserrm17L0=
X-Received: by 2002:a05:690e:c81:b0:67d:e933:44bc with SMTP id 956f58d0204a3-6802da8c0d8mr1071465d50.31.1796828936872;
        Wed, 09 Dec 2026 07:08:56 -0800 (PST)
X-Received: by 2002:a05:690e:c81:b0:67d:e933:44bc with SMTP id 956f58d0204a3-6802da8c0d8mr1071439d50.31.1796828936477;
        Wed, 09 Dec 2026 07:08:56 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.08.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:08:55 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:34 +0100
Subject: [PATCH v25 02/11] dmaengine: qcom: bam_dma: Add
 pipe_lock_supported flag support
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-2-06fa78ed43f7@oss.qualcomm.com>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Udit Tiwari <quic_utiwari@quicinc.com>,
        Md Sadre Alam <mdalam@qti.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Peter Ujfalusi <peter.ujfalusi@gmail.com>,
        Michal Simek <michal.simek@amd.com>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Vignesh Raghavendra <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        brgl@kernel.org, Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1807;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=YEQ/xy7ZlngXpnp7w2uQVk8BzkTeEt3SH+dewZrdVkk=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW78vxbLGlWptZlz6SJRREL8C1iDr1vkUva3v
 sl9MW2bCVuJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/AAKCRAFnS7L/zaE
 wyJdD/0W70t3UfZN321BPosipoJPHyeQTsD/zlenzLpIs2sZa2is4Ubfr87nRYVwiaGYsgVVzJ4
 01ggrc7AkF0ppUXiIiII4r6ULhHlhkfntlFcl+8xLvITe3oOBkdRXsaki0U+f5Gmo9DC/2fzu9q
 SOo5If8uJY4wAsnCSZnFlZVPqQdzmtVGDcKc1QKuVru9EXPT0SO1RP/FRKgDFnU5prNGT5JgcWu
 Avze7Z0jYsJa63OKPj6RUbxCLQP5LhZsOjDdwdaGV63bwwkqY7QYrkcy6YhKRvw+1oKfJFHLXLs
 OEToDf5Kp0Pn+uchvTRrs/plrgrvVUQpm2fD3exsA9StCXO+9wfDprHI2nPFnd8UKOA0SJG8z6I
 nRdSgS9k268+MexM1Yqk48DaxyAkFK9xpfLUWkStFcrIkPG+C6v+bi24HJ5xtO+Q+Z7QSKxeRPE
 YBQkFG4xtkau78+9ViyBJTIUBG5JW9SIbsrTpqNIBl3b/RkY6C3t7+0Uc3RyGJp9OEFIpnIshxh
 BJ6GJyj74lgGDjZ370KIPpy73Tj7uwiHEXetwSxJ09OQIOlw+53WCh2cZUF+3kse0tNMDNBVRTj
 ZvQVO3XfTXl1Brsh1ZsRmxMh+Oh8hvUWKfbTQ6gZzW8pEUFEFGVKz/eo1wz4tXeO9ZQYWTxdue1
 Jr/dnxgFkUV0WKg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196f09 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=59KIZN_EGYqszQ9KW6UA:9 a=QEXdDO2ut3YA:10
 a=yHXA93iunegOHmWoMUFd:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: YgrkQkO3K9Xo6keGuW9dYrURFrqKMgJi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX4xX72xguGOEG
 TImwhsINiIsQOntuPlJwJl+8TXatChTBO8cW+3YU/VRjVRxMLDZaAzKlgrEECm8CdJ/B6pHUBIO
 uvm5W/oygNnSJFMFTlGxvrEdYdtCkP0tCoppkLDFfpZRQVt52bVyW+8vm/Ny1fp+n7Q63XH45/H
 /B4+T0t5sKvhzfFxPSxPKi+5sl51fTnmpvFNVLxcnvY5cjbTZqxE1FRZbD6dkdNJD0NvjJE8Fu9
 4KegOtypAJwK9BDX28KpIvK2AbnSXRTQboVDNRHfkslheCDsavYrUIRVOmjnb3FVSG8EMLq9ECh
 14DQM4scmhmcEgrN0/cGhtnyD8dPDL2tA73L3oIWouW/VDsmRXkL4b0wzChruFCV80ZLTGPCGno
 0yph6/zFkb4YIlpuimLrJUlXJhMwp89b6Fk1ICRfMIr0GU5IUCR+dH4tjptffdetnI/0E/8WEd+
 OBuuLbbPglsPl21D2ag==
X-Proofpoint-GUID: YgrkQkO3K9Xo6keGuW9dYrURFrqKMgJi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX4K7qwEVi0XnH
 vGXaUg047z1Ae/RmpI5kwRll6VKsG4YTpr12daAXGtl+ze1vjubjyfJFAFXXWq+ll4+wM1f3+MN
 gSBIWxi9d8BmD6sKrR65mJfc4Y2Wk3I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

Extend the device match data with a flag indicating whether the IP
supports the BAM lock/unlock feature. Set it to true on BAM IP versions
1.4.0 and above.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Acked-by: Manivannan Sadhasivam <mani@kernel.org>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/dma/qcom/bam_dma.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index 5f213cfeb036c505f6826ff36bd9cf0d7215d4de..a501bc009b24bcc9e0ad8531c0dbbdc067bb5d7f 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -114,6 +114,7 @@ struct reg_offset_data {
 
 struct bam_device_data {
 	const struct reg_offset_data *reg_info;
+	bool pipe_lock_supported;
 };
 
 static const struct reg_offset_data bam_v1_3_reg_info[] = {
@@ -180,6 +181,7 @@ static const struct reg_offset_data bam_v1_4_reg_info[] = {
 
 static const struct bam_device_data bam_v1_4_data = {
 	.reg_info = bam_v1_4_reg_info,
+	.pipe_lock_supported = true,
 };
 
 static const struct reg_offset_data bam_v1_7_reg_info[] = {
@@ -213,6 +215,7 @@ static const struct reg_offset_data bam_v1_7_reg_info[] = {
 
 static const struct bam_device_data bam_v1_7_data = {
 	.reg_info = bam_v1_7_reg_info,
+	.pipe_lock_supported = true,
 };
 
 static const struct reg_offset_data bam_v2_0_reg_info[] = {
@@ -246,6 +249,7 @@ static const struct reg_offset_data bam_v2_0_reg_info[] = {
 
 static const struct bam_device_data bam_v2_0_data = {
 	.reg_info = bam_v2_0_reg_info,
+	.pipe_lock_supported = true,
 };
 
 /* BAM CTRL */

-- 
2.47.3

