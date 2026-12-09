Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828944;
	b=Yk1vd+eJwOHbokZCBC/rqujttNFjAtyZUsc5rttRZUyXhWAO5TknV8amhjZO3G+2Jx69
	 z3kZcTM5ytHLkk6ckt+ygTt7jPz9btdGK7ohlDPP6leOQv4V/KyCY01e/LSz9kQ6lgfX/
	 6EZ8zY4V6fDWbhqZzhKBHCQnmR88LclNRylgvUEf2ixs4wR2Qc7/pwXgskXRunshxZnwT
	 8akeOUu+lqMNTfLggteOkjtQW13Wr8q3I3OobXBLzF6mw6/RhxutgOtNsEe1bqMjTdCqa
	 77jhAgZvvbH6VVQn0ojrUatGdwEFNHwSjvzDTgKSZ0fLn+Ep7vVHJ8+iYFfC+z0+Phw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828944;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2HaggUT4U91ih4YKDiBpPkKFqxo4MPAJ8JB4JP/WxDU=;
	b=NEcjWS8T++T2udjAFwKkrARZf35lkmk2+GmZeRXA7buW8efnmxKGRXi6OrQ2YcuihuMo
	 jqtmapw2NM9AQf5nll229FN1RbWk9iryelvAQDDcuJdxoGCQtsY3riFaff99VGqh56aaC
	 YOXa39gcqimL7bEIGpIkjBCX7CD2YqpzaLQPsNNsKJXxB6tKhepClyvMp9yukngvsh+Qf
	 kmknfP1LIVsZ8Yx+ec8Ajf4b2nLB+FnGCEyRYcDASFZiHQNUryVNHyTRH9di0aXMMcBJs
	 HT/tmx+cqDzMBM3rDsGVCG0JCiC8Soz1CqrvJEcDe6zlz8u2yW0WaC9F7A4zRK50zwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a1AKzutN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Onh8Hrny;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5219D606A681
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 15:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5219D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a1AKzutN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Onh8Hrny
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Edrqd1658512
	for <dmaengine@vger.kernel.org>; Wed, 9 Dec 2026 15:09:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2HaggUT4U91ih4YKDiBpPkKFqxo4MPAJ8JB4JP/WxDU=; b=a1AKzutNk28G8IWI
	5vPapqxtxi4LMgyH6IUJv5pyZhfUT2FiUcxNljKOHPEYgUCCXRtGNVfF9KZvaYpB
	tdNHPizD6GefrJwsxEOYE4ICe0bGoVZRfbhA9bCg1Zc8J9/sUC+ml2NDKoprGhiG
	tyZQxyd/VypEUi9eXxfyG9pra4jgUk7Uafg7iltgQ6F8vCKORYiIxAPD5f3zX0nO
	IpU0EzJSrbY3ej3aTb1x6oloOIO5SLnmzW539zcT+5Y6tkVQtpLfqz/5cFZbU8S+
	G229QpFE9qjJfCDM/nWbaYqTFawqZZXUT3+dPj1qG2j4mWJ4NlRJezCy20jGFo5h
	zABUVA==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv84ff-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 15:09:02 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-86c3a053d9bso18772647b3.0
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 07:09:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828942; x=1797433742; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2HaggUT4U91ih4YKDiBpPkKFqxo4MPAJ8JB4JP/WxDU=;
        b=Onh8Hrnyxum3yIPWK7SAUyCS46uqPL5JPJ8h5ultyHacf7yiwExxg1GRWlxXefKw1S
         IKTKn9OayhoEgEI5ep9n6eqa5ZUJp73W4aITIU2/xFUjzEW47Q43pqmuq0GXWrA7/+4F
         nPkZeUgJKIykIKafKoY1jmUcW4IavgdDCJM8XERtzgTkY+bTredKsIybci2crxXrAZ9H
         eG0C/iTlWzQDuERtmQjkMf52sQTp+7LNwxBT3AQoJWkfyU28B6aD93P7EgHGaCV4BNAl
         Ysg8PGfNo2gsn+5zbFRy9ELAFGRAiTiAZOVj1ED7Y+gbAucu19Dj5J0cw2ofD6ebT3Nm
         uc4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828942; x=1797433742;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2HaggUT4U91ih4YKDiBpPkKFqxo4MPAJ8JB4JP/WxDU=;
        b=fyLtFicVEaRc5Fy4yXj2lxJOPje2mfqeoESzB/PDQlKI6GF+KSoinrUYGvaJ0dzthK
         nUPvqthzq+jGgIh5a2nhR6Maz3bqPbaEcslBXQHf6oP7ALxsLIEhpUNeRN0jFDXNh965
         pf7M5keKaXK5VntGPEUxR8R1clypLf5P2o7BUf5+yHmR658pnp16aKZdoY2Z5HLuPmOx
         13GRcGJXUr1u78EiaCatpzcfJGadteL52enIRNvlpYgCmrZFTFisjaQWw9hdy3s6xk/L
         RpX3upneJXdfOTsd7VLUA1lsjFSQa2vUVfoqQm1mQJex7W7rQicjYZ0nYHPHApKGNHpN
         c8Vg==
X-Gm-Message-State: APuU4Z/JPvoBZ8afCPAVWh3TJkFQZsAev191ABv8d5ig7XwcnI/SweZD
	MFUDWe/YkHLQRsO3391eWLkCDhdhdtRMRqzjZpRzJRWqch/ll8IX/Zus0Kc2y8H74hT/Z2wkEO4
	k1PiPMwViF01dtciPNiklmYfVX6Pqo0UrmatDKszlgInOtFd380g1V8P023b0zLE=
X-Gm-Gg: AZFdTZcEuwFzixjN4+tf7fgzCg9NhSMXM4JPoVnGgL4GTFwPne2WXNDZj2BslG3hpAs
	KHprjd0GHVzA9zDKIe/ynWY3s9RWCuCLHSoBEHOIS0EpdWyUx2+D7gBfS4op2q8W8VFZj79E4O4
	aGCC8ImuQCeTgJbrhRzsZ6R6ujQr3WbIlf2rM7+7m8DzOAo7JX72helQSd/Im6rxaEuyuO3xVKV
	apdQRbWnlBO12+r0xaaxyBucy6brITECn/l88v7Xt3hVAQMbN5NyUjjm8F21ukdgOT/0Argp1sC
	7piIkTsySCD9LciK/e2Q2DLGGnLYwOPPVFsVUMY5DH2tUv1rkRz76au7F9gMSLdJIS2VUGUj0++
	ZkTasdHtsFEoakt0VdzPHjSEOyHcaib1UpBjnjSV7Du4qJhL8ypbh9dnbakZHIaRjs2J969z2M4
	2JcXs78XpNJLJMZzjMAiSYwmTd9nf0lsr+oPACEs3jq7/5/bzOoHathPEQ+I3Gwr4=
X-Received: by 2002:a05:690e:134e:b0:67b:f249:5b16 with SMTP id 956f58d0204a3-6802db01f27mr1405567d50.55.1796828941603;
        Wed, 09 Dec 2026 07:09:01 -0800 (PST)
X-Received: by 2002:a05:690e:134e:b0:67b:f249:5b16 with SMTP id 956f58d0204a3-6802db01f27mr1405530d50.55.1796828941103;
        Wed, 09 Dec 2026 07:09:01 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.08.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:00 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:36 +0100
Subject: [PATCH v25 04/11] crypto: qce - Cancel work on device detach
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-4-06fa78ed43f7@oss.qualcomm.com>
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
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1991;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=uehExm3m0QCMYWDijiTQOE3pDGT9F/lyxwmdWqryqno=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW78z2dEjubpzGK5oFFtdihzpK04fzkL5n/2J
 Y50wkqucO+JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/AAKCRAFnS7L/zaE
 w653D/9TiZuYVvkjGMkBm4Kopc9BvIp1R+yyT8QvWitOe2DMO7rKduygDEGFqqRYaCtTH7GIhR2
 vDdhIQfOX3ssI2d0XG/ydMbl1FEnSBcyuaoY9vjZLiYg18Dzy9wkW+BTSpmHsM0UXa0LuUEq1rV
 8zoq+mIwr2wxjF6luk5VPuvzH+8h9Az4aGxrWzmnyW63NFE9yZq8HN1BSJyAgSb6jaD8PZzYcQE
 WRDzqo7amTk1y6jsl2RwK5JYUembZB3J10iZGB/hXWakWy/z0B7D9i4tt0Y+eSui9GTVyEM+Loy
 uf57iP6nVvArp2uQivKcCMryeuAm0mXYlZ4wVm3Gn9Yib3RiwAkiH3T8xc8mx/H8Oy+idABL8Vi
 EON+aHXo8y9Wr3IbrbRh6qfOXXY39HMQnHw6llcvuK6H08LSFtncQnGxQF6xIVT3FCy7gDnuptE
 4Vmn9gaIMmj5J8rRmYd1JkwRSLhpV2CMgssDLqwhu8ykZXFc6GxbAGPVY7L2BS11yFhyuy9fhCP
 KtAPWSxcaQ8JzOsZSExD5WgMJtS67cewaBK30PjtcQFFnRk8NvEyGxO9wzXw7eyPXB1amaCg0cI
 OyPfvdbIhFlfwDPAS1atCORmyN+9pqfrdfL7qeuO9g4KB5rKUZ8JndKq4tJTx3PPCg6wm4cqE1/
 a/tYSMS6dJXKACQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX8/bY9U3Gb1Vq
 vO4zTi47YZFGShKwanQyccBaNImCz3V9Ajqvalh1YuXHnHVojh8eE8L/GIstdygFP6sTBhJv9WU
 vq74fbJB1Vg/QU98SOh7T5scEhJoh5g=
X-Proofpoint-ORIG-GUID: rIDBPuXu5QgUCVrypgpn-yyBN-Y9spCX
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b196f0e cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=c92rfblmAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=fKextUg1AYsGx-7qMEgA:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: rIDBPuXu5QgUCVrypgpn-yyBN-Y9spCX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXzW/i/zv2mx63
 QeaZkEEnzDdl6K/2OLUQZVq2Eq3LahtVY7ALbDoE/7Hq8XZVPzHujsMiRAEaFr+9p7wMVHMI39r
 v9mS2RzUGaj3HBId2kIsfX427FR+U1b/Ht50TAAJNqE8AkZfPtq9lwqNISF+6ZOa2ULoRvMrfKO
 cE12JFGtopelfsj6+Vi1PLZiIcjiheUFCYkEjROBUCnAYhdegL1KIMbPrhJDHPwDr0cvORSea87
 TRJrnI3AwjLey7nhCiZOhRpeaiIhVmD5AsGGiAPDBmfDgcdpzoMPrlspFxS++PBvy2e2xGzL+rV
 xiHeA/d/iwGaWKiWundP45dXzxo3NNZSG4WEy+WPgOEatp1hV4XfMtR7PQcX4mbTpKK+VgiP7Bf
 MtpIMVzkFET7lWBjirb9UmeomDLigVqoCDv+8QKvViXIUzqR6V65/2sQ48AnnnJuCbl/TJgyoMP
 3WtAqeboyuzWOgr1Sug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

The workqueue is setup in probe() but never cancelled on error or in
remove(). Set up a devres action to clean it up. It must run before the
mutex, the DMA channels and buffers are released as the work uses all of
them. Disable the work before terminating the DMA transfers so that a
late DMA callback can't queue it again.

Fixes: eb7986e5e14d ("crypto: qce - convert tasklet to workqueue")
Closes: https://sashiko.dev/#/patchset/20260427-qcom-qce-cmd-descr-v16-0-945fd1cafbbc%40oss.qualcomm.com?part=7
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index e35027093baa6d5eeb3656a97f84d9553114b74a..be697ff466b7d366c9f6ae83220463a2bc43994e 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -203,6 +203,19 @@ static int qce_check_version(struct qce_device *qce)
 	return 0;
 }
 
+static void qce_quiesce(void *data)
+{
+	struct qce_device *qce = data;
+
+	/*
+	 * Disable the work first so that DMA callbacks running until the
+	 * channels are terminated can't queue it again.
+	 */
+	disable_work_sync(&qce->done_work);
+	dmaengine_terminate_sync(qce->dma.txchan);
+	dmaengine_terminate_sync(qce->dma.rxchan);
+}
+
 static void qce_put_parent_module(void *data)
 {
 	module_put(data);
@@ -290,7 +303,15 @@ static int qce_crypto_probe(struct auxiliary_device *auxdev,
 	if (ret)
 		return ret;
 
+	/*
+	 * Must run before the mutex, the DMA channels and buffers are released
+	 * as the work uses all of them.
+	 */
 	INIT_WORK(&qce->done_work, qce_req_done_work);
+	ret = devm_add_action_or_reset(dev, qce_quiesce, qce);
+	if (ret)
+		return ret;
+
 	crypto_init_queue(&qce->queue, QCE_QUEUE_LENGTH);
 
 	qce->async_req_enqueue = qce_async_request_enqueue;

-- 
2.47.3

