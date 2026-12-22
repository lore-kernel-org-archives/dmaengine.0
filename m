Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797947539;
	b=oPLxNS1z3yoUuf8ZTe9b1ZS/QcW7AyeiPHpfHpT7jpuAzHVRSBtyzQ5X92nm976cjDP2
	 k+kygtrNpD1wOqH7vTiOAT9fQtGheeFoZkvJlQDrvSOpHdVvpzu05P8s6AXccuVKABYAd
	 uXrQDhR/bp59sDASPOiCmudvoP0rqztr7/gox03Kh6lHKVpgguWIJwMSo7ACwYtP8hwz5
	 7joU3QYilQ0q5OelrvcIsFrhgWHpi2VpW+L+hOdBZARmG3tuySZySojCO8lGcuDZq1YuX
	 40nCIx65a8dcRFtocqrbB6++dNoXvxhF6MYHMiHrpbMdzvUc5E2Qx+b7nvXyw9HVeMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947539;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=;
	b=0+iigYLjOdPGGiZIV7LzAiDmJd/9ynXlOZ8GEFwMpH2eHmVkHbHdrvdj7dYBzR/vamNR
	 zJhXKJxIqfO/cWEm+w0DUpUUdASAbRO55F1AZWgnUbjucXVOcYdHS81ZYwLgqAPcRYSx3
	 xZx1sy8vRZWyZx1PgipeGomq9clHNuq4sOhrbhqMJUwZX3m7hzK0Q2rUABEmLGZkZhaGN
	 5bC1FM3r7t7NhmfZBdjG9EkdKBOOfr1zkG73drZwzuiS8BOff380hXJpck9OLVdvf/nz0
	 VaxkNx8imEBBPyQBHrNupesR++H7styhJzFs7fY7jnrZApQ4KywLvYg54QD2yfjlfWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOeDjarM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PDPn4PBd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D53606A339
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 13:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D53606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOeDjarM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PDPn4PBd
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDYlKZ363077
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 13:52:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=; b=SOeDjarMA1aes/s2
	/MvTjHFHU4raDgWpSpXCNxWor8U1SJTHr/Hy569Y4zkjqtodjJLioD9NLcT8GHR6
	w7VHIdm7XijTv+7Xj12jaMTUNa5RlG60AvtHqimexMAKmY7sOm83XfhbBMO2K3Nc
	OTiNbbVVwcWQz9wxkj6oKp8ElNyCgJfrPOYrfSbp0Sy18W53Q8ikPW7d7xc4fRWq
	DWg/3bR02oZCJcZ1mX1uotptm9JvGvayQ2t9NCHAuvQqdD1Y2PdCokx/iUrl/F2+
	O+yTlmB150ozjj0tXM3gkbwHcpyWmoV/V0P969ZFdrHXjTLYuYF43rRT1bq/lQe6
	daAhvQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1thf8e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 13:52:17 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37beso184659385a.1
        for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 05:52:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797947537; cv=none;
        d=google.com; s=arc-20260327;
        b=G5HBUvO+Rm8+QugEMTWEE/jzc3t3loVRWCuGYZjJP/FArUpsXv8KmafMXeu5wr8gqI
         0zKOapX7w4FBhxZoIbHANPVPYlAnqo2XBCmmn45l8Rw4j+KF4GGp6LEBF9HCf7496SUc
         U8FysI0qZGLBvMSDJfSpdkKwAXpSjsK32GIb1G7c6LNiV0sx1I2zH6HMEOH2a2nZBIqI
         vFEj7wDk4I56jYw28ejmI5NZss3v0wcAXL9qBU79UJeYexmVsBZThBk/VjBylNuQdeKx
         e+eBawkwaKOuF07aK2ez96boo3e86+DzurB7IComfsfdxo1+rWEqHcd63Dsu660QB6V+
         6uhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=;
        fh=M6O7JybQgUOLdL8g0T/53Z7fQRmdQam6KQ6l407Nn/Q=;
        b=pkDA5IqBgNNUEOLJPKTjxAQBAJ3ZAUtSjMoHmVVv0mBzvEsOfkb26Q/xfvz64w4SpS
         gybIJccLougkIgSL9nHLUI4bCEPYFn5DJyau7Mf1lpl9vjyM7Zra0R4HIlHx02dHvcGP
         GfS3aAuQJhKNF8JrrAeU9PdAsLTAKYrrlJCDIlLOvLirv26tTHA2liRy9Q3L7bZpXe8n
         IqfX7WPs/mQ17fViNZcij37lphzVLlcoi1i+W7sML3L1YRJfM1KsPDTRefTmYwVKrQRk
         eiCszulftpqV/KYs+ilSY87jXE9YPfc+Q4384dyc+WmW8O3f+bfFh+GrhEzEHjB1J3hT
         /Q7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797947537; x=1798552337; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=;
        b=PDPn4PBdX9Zw8p8F7mqZ05fUrHvJyYc1y+Pc+fWrd3evK9o1Xpwu8Rukp4lkyANEee
         wJgqfQQ2yfsTJXFUMWkd5GlCqLPQEUos/XHrtPJNtDCrvYxMdcjef+QeQINX0cZg2zj7
         ETFBvEGz1zw4SceaJoj1GD/EJzgRsA1I+E2zQW/ILDpJgL3xIRTOAPi/WLmgoGoQ7Efx
         fcrauwRUxURC6qRU5JJhw//zVBX+CSdbnNtbGGGQ15ZlWeuCu+a7ganRfy78ByIjybVs
         5edROTNs0fkz1e8tnHJPrf+WwZWDC/2Sa9dyXa9K0BvD/K9xIHg1kAY2K/Ovxu3e7EMu
         MJXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947537; x=1798552337;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=;
        b=sSPXL2LSr26GEq2rZwmAH3kTrZ2f9vUusMEiRLhqOQE0kDTRK+bifCc3WsyN8mU7TP
         Gtp5drif3MyZGFhR5bMxDGWQjLuf1l3IZraPn7pD2t74y9aMB3C65S/IMEeTXWvARyIJ
         anhwjpiq1GW0pPlM0bqLDfykdvjMlmv7YD06UeTkXqvjfeBDVZ6a1ImTH77/S26Cf3L/
         iF8pGNByRIDfAsDA3Kyl4T7WKNfw9JNeZIxtuv/I98ZHmhXm5hhUKaUPxjqYY0n2FeiW
         aUp78O0ZdFXsMDVOrkrErUFsScSD/ASrMnVb2I2K9miDlRfv3ckscOraU0oYX7rkWQaJ
         OgGQ==
X-Forwarded-Encrypted: i=1; AL+hErHfn4vm8B67YaPLKA/b7HB9csb7lFEQdNTeSUsfGqQwJic6trMdr/ReTpJvyjORJWSWBGFff++qKpo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIfNf9OftWNS8fsxFMYpQbtF1rB1xMRrh1B1++qZoZ0WUdgkeO
	l96HUbFGYRdvzY5t7v3VYtmlVHkUWk6gbzK7ShKPwVbVQefsjIzslA322ObWM1/Uf36ua7G5u7G
	rIJIYUDxx2fbESLHAyX3yIJDyqB3q2L4s6kg/iM3/4UbUAWldvRLITG+vbk2dewGqZr2cWn6yoh
	tXvs4XieHUk8qED1AJGET7fhMc0M3tO2mhvfEaKA==
X-Gm-Gg: AZFdTZf2Z756p0F/uXuJ+ZUIYYQ8lYUOESDx5zR85WuHZ1ZgxpN/J/yRAnPdLZm+BGs
	2SowcN61zkEWyYL6kPEp/JhbMD4HeHANTUWyLOF17GxVXQ+/U8HNYL21VNF+5fWVvQngBAnWrBx
	i7VQkTQGQyS2hNLMmqpwisFEUoug1lQaaoVtjMnW9TCofzKSxGsZHKxUYDDG6gjpIkke56NHWkZ
	Ao1JxUK37P8igM4tfBjUI0I7cAxRzgb239AAxRSoiQPiiPMZAchl7w2INvJZFSGZwwq/i2R4JCV
	M6lRaomb9/PHL/ySiQyFw98RwXDMruSDuAQb/j4=
X-Received: by 2002:a05:620a:4512:b0:954:e28a:f9e3 with SMTP id af79cd13be357-9562d1841afmr335436985a.67.1797947536909;
        Tue, 22 Dec 2026 05:52:16 -0800 (PST)
X-Received: by 2002:a05:620a:4512:b0:954:e28a:f9e3 with SMTP id
 af79cd13be357-9562d1841afmr335430485a.67.1797947536338; Tue, 22 Dec 2026
 05:52:16 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-wwan-fix-remove-abba-v1-1-b46ee0968956@oss.qualcomm.com> <50540063-43a0-4bef-bb99-b65692f115a7@web.de>
In-Reply-To: <50540063-43a0-4bef-bb99-b65692f115a7@web.de>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:52:05 +0100
X-Gm-Features: Aa3M54oSrwPTot4OwfqVjltmLe2leM7HWlF8Y7a8nW9nX4yzSJ2fjgIFAmP5_IY
Message-ID: <CAFEp6-0jwp7QddULxH6_8SnuV5uM8kCpgP6LuRhR--5tWNkDBQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] rpmsg: qcom_smd: Abort blocked senders on edge removal
To: Markus Elfring <Markus.Elfring@web.de>
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        netdev@vger.kernel.org, dmaengine@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Andy Gross <agross@codeaurora.org>,
        Bjorn Andersson <andersson@kernel.org>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Jakub Kicinski <kuba@kernel.org>,
        Johannes Berg <johannes@sipsolutions.net>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Stephan Gerhold <stephan@gerhold.net>, Vinod Koul <vkoul@kernel.org>,
        LKML <linux-kernel@vger.kernel.org>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzOSBTYWx0ZWRfX/S3pkZUiDceA
 pSsZco+hA+Cfo4rUe1opEg1pLoj441hSB20R+nufwP4xs00pZ5kaSVwEpnpD7F7GIb6+ZzaHRmI
 a85LHvp01hfR5fadVd9ZWuddWDSm0nw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzOSBTYWx0ZWRfX7ZpLaOgo3KyX
 kKjptQrf6BTeoFOlcoPb9HsU9ugChTIvk/rQpxm7ldPNYhNJRs1o5B5X35uUab+OaGfGSw7834j
 lw7aJZDVIM6jjseBPgXYhGKLJlK7b4fOCLFwujRp9EIwueYpbzCCT905AUJjvI8G+b8DYeYnSAH
 iwGrg23DnevF54O3OvGb21BCBPdWCMBDTbnS+RMRZXT1YE2snMNe7TZdZT2VUnZQ1DAwmBr5H+7
 DBBcFgl1ix2JY20XjjdzT7pOmGRSJQP9IJE5mLMJ1CfFegsit+TcVaKYHzHBUj2Fc/lw49fzkKh
 gWac8B/qFHfrIZDq36A6QydHY6hVmgJQyaSYZlpTpJbBLf05M30chnBl/2QTVgKmUrzrzTzu7lE
 1oPK68vqpSGVn0sqFvLxm2UsVGC4X+uTP0G99IytyR1yN4RwUGOEvtRRK9SmvJOAFFGBoB2GGUG
 jyqAsNHAk2QrJuEwkaw==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2a8092 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=P-IC7800AAAA:8 a=625-r0rHC-xZLXZePDEA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-GUID: dTdnsOLJghdrsaSOW0ofb5rQVLvEANXY
X-Proofpoint-ORIG-GUID: dTdnsOLJghdrsaSOW0ofb5rQVLvEANXY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220039

Hi Markus,

On Tue, Dec 22, 2026 at 2:24=E2=80=AFPM Markus Elfring <Markus.Elfring@web.=
de> wrote:
>
> =E2=80=A6
> > +++ b/drivers/rpmsg/qcom_smd.c
> > @@ -1540,12 +1540,26 @@ static int qcom_smd_remove_device(struct device=
 *dev, void *data)
> >   */
> >  void qcom_smd_unregister_edge(struct qcom_smd_edge *edge)
> >  {
> =E2=80=A6
> > +     list_for_each_entry(channel, &edge->channels, list) {
> > +             spin_lock_irqsave(&channel->tx_lock, flags);
> > +             qcom_smd_channel_set_state(channel, SMD_CHANNEL_CLOSED);
> > +             spin_unlock_irqrestore(&channel->tx_lock, flags);
> > +             wake_up_interruptible_all(&channel->fblockread_event);
> > +     }
> =E2=80=A6
>
> Under which circumstances would you become interested to apply a macro ca=
ll
> like =E2=80=9Cscoped_guard(spinlock_irqsave, &channel->tx_lock)=E2=80=9D?
> https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/spinlock.h=
#L642-L645

I would generally consider using RAII when the driver already follows
that approach, to avoid mixing different resource-management styles,
or when it significantly simplifies the code, for example, by avoiding
error-handling paths and goto statements.
Also, I would avoid introducing RAII in a fix (intended for
backporting), especially when the original code predates the
availability of RAII helpers.

Regards,
Loic
