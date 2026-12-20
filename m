Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797738355;
	b=dQJZD/JS/OJ/9kpicxX4DIzEhW7Wr2200CtlK5ovNirUUKzllcCSHUhMmBSsLoggCq/W
	 zve+oeXvNZmUVigi1tn8JbNlhPZ/u7ThBOjF05wyUyR8o8/FUUjyn4j/JmRZHCIkcd1mb
	 0TtiQHMg1BnKz3uO1/VyPT5hfI6Eeq2W4Ig4PI3Bdwr3X8SeuVB4G0gUa/dKV56J6PFH3
	 YvMthqNXGwX7kWIq+6j0H9lAXIGY2NrF+3sWa8i9eZtO/dfkG86Zge5PbgcGo92FgUCl5
	 +z4NbpsWxazf35B8h69PendcdO+FzPI+7wQFGYK5sle4iRHUWjIdIhQdVdSCA9gaskw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mO+8R7zNwA1i5Jbxzo4hlG3ecP/fM2Qu9W4lIPzmqdo=;
	b=0UEapb8ukzxg04AkBpVr/bv0LhJCErr8jvnL/DELA0J9BrR6Dt+QVGrFDcACgclX5VQl
	 pJcDSZaLj2U62TaRO2sjR8K+2tYNVq6vr11ZsTHgfFX52ZAoJ1+fEjvEFaPSzxmaLo3k+
	 qRmggt3pdLOx5XFqn++a8Hx7hEf+bMLB3dBb0JVirHBcal8W4TnxH5Q+0/04GWAn92ggz
	 If3SjNtoZbjqq/ddkLvrFGq4lzqwD1wNkeuMMyXh4Vkvxj49Nb6sV+l86PbGbNAAr1Djq
	 AF+vSES0u3ksBNEXb5zvCH1L7YVMRxkZ54wiR1B/HImJ4+ZPiokZYx6s0C+RDbuLFAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mUFGhrY1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KVkX7OlT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EFAD606A325
	for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 03:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EFAD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mUFGhrY1;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KVkX7OlT
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK2kjUQ2361653
	for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 03:45:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mO+8R7zNwA1i5Jbxzo4hlG3ecP/fM2Qu9W4lIPzmqdo=; b=mUFGhrY1EHC/4wVd
	IX+aX38ur7pyrlwE/pOhZdgeoutYRdliJmm2HG++ZDg90cxteucEb2I0VjynhhJ5
	tKEBUoDUnZODw9TUeWfOhnUHrXp1dolOHeZY/9N+rIeLf+DIkBCY7fKy8320oSqo
	3Gkasw41SRRze0dmWMKAofBObsSqvuSMQ+xKagVZeHHfsQY0gOKVn/aTMLW1RqGZ
	7TBtLfIPOdNv0BpI2Kc9LwOy5VhW3vA9BQELacSBlJKpE6YVXipqWW9aYRohrl26
	XSc4WV7pJno9qM4JQwML7tk/nc7rxYNOMFd0tvuJxxtJYotAibsfgb1KlrFZm/f6
	Ua7DQA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj542cg8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 03:45:54 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b18c67095dso43419017b3.2
        for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 19:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797738353; x=1798343153; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mO+8R7zNwA1i5Jbxzo4hlG3ecP/fM2Qu9W4lIPzmqdo=;
        b=KVkX7OlTYT2R0NKMU623pdvDQl+C4LwHyPQTsLG5peMbAA3Ro7uUUdX6m55BG3efOM
         HFjWZz0C4MAxsYCTJDIoRiZHMVYHYvzR24N8QZZvRxznTdwf75TB1Ei7HxUJc2pRXIqY
         M/V2bburvLeqgNIqasre0dqa34AUSv7j9B+KpbFPHq/OatPQShQown9scmXZyRJcgfCF
         QyCpLB/w8kvAMyhcM6fT0LTtp9ZCJIkCJUijYJZvbscSfzHxO6dUarvf0OBVQGhnAayt
         jNw9qYKmbz+vhx7brVWgACBYeHUmrplVqV2PkePUtY2nQgOmgOax/tSIWskFvtL7xdAp
         sQaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797738353; x=1798343153;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mO+8R7zNwA1i5Jbxzo4hlG3ecP/fM2Qu9W4lIPzmqdo=;
        b=jpZo8XSx+fU0K0nzXKM7HASHOtj0az1KjTOWXUtrTpwFMc76mY0bpcxgRipcxf7AZr
         04blfSlf8C4TtAjcummLkJxPg4WjUOXBP7Fe2B7wkH5Wm2ASjBG64Clg2ztnmx/MR6Wt
         DCuZ+YeHv731SQ5J9mE8IGqLiBOAAnUMvFBnQxGvVLJWJjpSaKgZvnEU/dXkVe02nbop
         4aH2rhlauTuYjNxzpJHEYDA+QfIRrGRaZSPnd8cQ4m5BMVulyL/aTdWzI6BWddqUYfK/
         IqhKpwtfrxpqQO7BoUDVERbyXYBt4XqvNJ7d6RN9fMPlmbda+ZodrWYHvuy0CjbPNNZL
         Ju+A==
X-Forwarded-Encrypted: i=1; AL+hErHsRJ+2Ezy7wjFB/+2+cbhEzNFemCVTyeh+I/y88iTzLGy5J/O6Y/3upb5xHbuh7uQV3dJi3vyNYdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uERrZ8wOC6bBht5TE5tLzsDj3V+BX8NeYtRZ3PtZzkVzRinult0
	3I7DXK5GTGB4jBzxTdqwPBBs+AssYH3bCDMp3UD2SUGlRxiCG5THJSdTWjYF3HIKmrveez1Q3Sp
	CkOW659NcB+0B3jH9YR9HYNHkFVDEucy48ivpcodkTduvfPk2jL6kNCEzfq7JMlo=
X-Gm-Gg: AZFdTZd0APwdApCfWIMH4Javs297g/jqtnBJiY+LCEN8WQnZNnJ80eqXxemk0c1c+uE
	6O/GhOaBKvTf+MUIuakxWRi2Kix+cMs6Ds8aL+DvJ66jKRbJvhSJtMvnT8VvRUIxXnDYJ8FkBgE
	Q4QsxQMKNlaoqESlRdfcHAW4h9xFKIzEjjGR6e06tYYoT2wLnVLC77AE9iTQQfk1WNY008zSIBs
	UFaeY2Ex9an4q4ULEDn6g/L5vajZtpO8ctSjm4sHgxtYvknQTGYyJUhlMsS4fPfxwU2Z6BO/JBu
	PMqbVSXleh8uQ/LTQHL4yD+wBKNzh5SCWIRZFdo0uS92S0UfX6WtZwhlPRzwhHUGqOxD8zV20x9
	X/Xm8VtZ9OTSo+GmKRiQwzpV9KGnw4+kQ3gA1fR1btDVQoVKvufo3PXoOSSENea0jz8t4llNreo
	FllzKGrTJcLw/ZTLG/8clOWWWlZ6U9Etjjqtbd8fbNXGt17/z6shJ5IzA=
X-Received: by 2002:a05:690e:4854:10b0:67d:b898:4b38 with SMTP id 956f58d0204a3-681d97264c2mr752064d50.9.1797738353288;
        Sat, 19 Dec 2026 19:45:53 -0800 (PST)
X-Received: by 2002:a05:690e:4854:10b0:67d:b898:4b38 with SMTP id 956f58d0204a3-681d97264c2mr752060d50.9.1797738352697;
        Sat, 19 Dec 2026 19:45:52 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e24219a8sm848905d50.21.2026.12.19.19.45.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 19:45:52 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Mostafa Saleh <smostafa@google.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        dmaengine@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] dmaengine: qcom: bam_dma: Fixes for unbind
In-Reply-To: <20261209125839.203681-1-smostafa@google.com>
References: <20261209125839.203681-1-smostafa@google.com>
Date: Sun, 20 Dec 2026 03:45:50 -0000
Message-ID: <179773835029.71086.3911224708996969881@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAxMyBTYWx0ZWRfX20dgouG98V1c
 KXNZunEovMLpbgFB7827YhBJpQLXm+G7OGEVbndUitrSDDRI8yTdSfmm73365XJQjQz/JMUp5Yc
 IpcdpWuQ7Y6r2h3eSsRdNE9n65/6oc7KTg+v7gdhoSXdtKiNW+z+tfhwk9m8jJolMETDlgUBh3h
 ViNsDykKwr9g5yq7Kix+b+YfXVLdoWGWPNYTdEIrBV1+yUIjQBbVQaHixNJK3eitd2yO0rkbnhH
 AuZQwW/ks1wsFQuHE/BOe+cLh2fcdb9oc4FlbJLWbLIJiL7/QGT3lxbZ3aH2blz6HaFo5QiKSPG
 nJL7QrykND56dMq1woVhVQhr6mv9uw4XTJ5VOplMsK02B+YA9MGcBePbRd7adikIhkVs9YZfsC8
 Gg7+gavEE0OZrNDiUhVzOpNkvH3UUc1TtUR0qiRhEv0UlHUxfj6tMUI0M4XkVm58tJfOfYMjYyq
 ZTrUoa4XMnmGAuRzX9g==
X-Proofpoint-ORIG-GUID: nd59_1FYAW2QzNi-SGBLs5x5sL-7dyik
X-Proofpoint-GUID: nd59_1FYAW2QzNi-SGBLs5x5sL-7dyik
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b274f72 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=FM8VKX9Q38XzqTfzZ1cA:9 a=iEaoyaKV8zrWfXJKMxShqVELOMo=:19
 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAxMyBTYWx0ZWRfX8gErSkbgFFmC
 LvRIOF7F8owSooO/rGZJv5LWAu4f/QXfAZwIoBoBlBefDpAhlGskMduERvWRvYSQfpLiRZ7vp7b
 JNwvpWnkCG6DwKaSHpQM7MLuIs+8Fps=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1011 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200013

On Wed, Dec 09, 2026 at 12:58:37PM +0000, Mostafa Saleh wrote:
> On Lenovo Mini-x Gen 10 (X1P42100 based) I am using VFIO-platform [1]
> to assign the QCE/BAM to VMs.

Tested on a Qualcomm Nord Ride board with next-20261218. Without this
series, unbinding the CRYPTO0 BAM after removing qce resets the SoC.
With it the unbind completes, and rebinding the BAM and reloading qce
brings the engine back.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Nord Ride Embedded
