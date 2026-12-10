Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880457;
	b=S8JgX12AUM7IuiVos/zMR3N8Ou7ctAWfoiXauW2/AyrEDJ3BW+Da/t2T00eAS5U6cjc2
	 IUcjutHsUorG9rwL/FuEO5BzxK9o0wdJQl+9XkNA74y92OklOde1WV1+3aPQP9KVA/eAE
	 pfyG7tm33dwBQ/S41x0GkSh+PTSRhmitl40/mgZYLXw4XV9PnjvTgKcTwy2TDwAqerSTW
	 hVDjw5gefzyKgRU79KQnn+BJUD9bOblxhmOpPDE6SD9l9pk7Fet4e2rTjuzFlEJs4tu3/
	 292OGjPbtbnHwUjF7gVfwiS96B70FqkM9bwElDdRF0aZ0mEnR7Uc2EpfBQPdttbsX+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880457;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nGEatmGYlB9yBuErkMI9JZJJki7RYlST+K5YPEr+WiE=;
	b=HR9MLYfzPSSQQGcZOZ/6TiJt7nLwhK5S2Z93WSId51vIHg9visZFtvrIcse552gl9UnO
	 gWH/eAP8civhdXMF6v5aZEOf3nUmzOoGAm+tUbadOpeUJDCzrozBZS6vNcqtERZe8E8td
	 vCyQCaZC6NRh1Vp4epJFc7x6/Elm/1wWbElZyosZM3+n+MO5cJv4FuIp/9x7UwG/LU9qr
	 4bCf/uNJSVUmFTdtgjbSdM7hgR7chZaO2pb6hz1bm2kvC2zpCqmsw6um5m7sbkxuvAy9N
	 HaaWPu5VVTFI21HCK2QsMAExp9pZW3dGn6tRiD+fQce4Z9qc39y2b01b5CRgRoA07nQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=IELxyy6M;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=onJYKnah;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB2E606A31A;
	Thu, 10 Dec 2026 05:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB2E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=IELxyy6M;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=onJYKnah
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA2uwVB2711000;
	Wed, 9 Dec 2026 23:27:28 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=nGEatmGYlB9yBuErkMI9JZJJki7RYlST+K5YPEr+W
	iE=; b=IELxyy6McZUX9bjKP1/91DPZJKBRp7psevtxXOmmNT3zmcN/9eyWAMihJ
	80EYHbH/n0pSJEUj/3wZIaibOh2e1IG/E0DytE/R7m62nywU6gyi2gzv1WnCvbzV
	Wd2o26LbfqUuWPNkCKeEVdd7WTdnqeW0YPevaVV2/qLzHDtV4rHPV/xVpRDOzqzr
	wXiIHHPVR517BpPO7IFka/X6PyaKe/d+ekJ1LS9RpFHMrOJ3CH5u2EBqETgdxXm3
	MHigp0Z51f9Ak/Ze6pTQTQfesSUioJ5NAYSafE8Wfox8mo3H3zbJi0cKyYp79FYM
	qTWe0+ZeCx9x1nLdNcLop5NGP3TiA==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012052.outbound.protection.outlook.com [40.107.200.52])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jfkrdrhtp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 23:27:28 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YMfwSGPFrFC3UEprUhAOQqwSR3IO8qu6/RHcqKJA93lNBRcgQ85HekystPNvO8W5uGjArJyTr9PGEwrfYXjeedpL+vuUtgW3Dkd1Y46anthGK88349n/IjtpCViUJdhkQq91/3PyKyThLR35IrT63+dEN4cxZodssMaf2o2iiCx4aYJ7+CFjx3XFz3zwxBot0Jbaer1mrRT2lLhCMqB80yBAcROm2RKDQzVczsW2G5IxabFbXS3o0kw6PMA01pNtKyahN9P3+IpBY99A29oYFS2o755TJHCdh1WRzMiJWMLDFooEzDvcn1MTc4pNYXIUefdizEsalWZRQwbshU6Z/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nGEatmGYlB9yBuErkMI9JZJJki7RYlST+K5YPEr+WiE=;
 b=DzVZY8yDhLnYQT3z8WOL7k7FYtFILoO58DucDTTkhngxFXEzml/+f2oGOnVEOx7t9ZJIrt1ZR7nd5JH4R2xPW10BU0AKlObYzdHW76rEXGwUeL/mNuTcWv1ulidlubnuO3hq+t/u0oRtbYXGOm+uhLzcA22/YM31qOnk7mK5oyFAa03jLT6w/90Kdhvy5eS727kjQGfSzuU5GNKhYNimDWJkvVBp+RCvmORCfsiLkoesLCu59AuCCAMRv3jicOJFqmKRXAZS+sSHLWSBWEAIdseWmaiu2GeN9+/dRBIdh77pQVjNJYD8e3wy/wQ446kwtCFPOyyv92j95D+qhiQqbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ti.com; dmarc=pass action=none header.from=ti.com; dkim=pass
 header.d=ti.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nGEatmGYlB9yBuErkMI9JZJJki7RYlST+K5YPEr+WiE=;
 b=onJYKnah1Kh8htssQVADg20PgH3kU3VU35tOzQxuW/RMD4HM0czARYQ0S9FDzdUe14lQ5gQAGtdw3r3P1pBqrF8R2+meiZWnbNXD7xJWISHNkgD2jfl+wglzcclgGNiawzhkBbg2KtUujpczT25iim9Kri2a6J4GhVNY+RWmYUs=
Received: from PH8PR10MB6645.namprd10.prod.outlook.com (2603:10b6:510:223::19)
 by SN4PR10MB5574.namprd10.prod.outlook.com (2603:10b6:806:205::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 05:27:25 +0000
Received: from PH8PR10MB6645.namprd10.prod.outlook.com
 ([fe80::8985:7ede:7087:7bd7]) by PH8PR10MB6645.namprd10.prod.outlook.com
 ([fe80::8985:7ede:7087:7bd7%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 05:27:25 +0000
From: "Adivi, Sai Sree Kartheek" <s-adivi@ti.com>
To: Frank Li <Frank.li@oss.nxp.com>
CC: "Raghavendra, Vignesh" <vigneshr@ti.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Peter Ujfalusi <peter.ujfalusi@ti.com>,
        "Menon, Nishanth" <nm@ti.com>, Santosh Shilimkar <ssantosh@kernel.org>,
        Rob
 Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor
 Dooley <conor+dt@kernel.org>,
        "dmaengine@vger.kernel.org"
	<dmaengine@vger.kernel.org>,
        "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>,
        "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>,
        "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>,
        "Francis, Sebin" <sebin.francis@ti.com>
Subject: Re: [PATCH v13 17/20] dmaengine: ti: k3-udma-v2: New driver for K3
 BCDMA_V2
Thread-Topic: [PATCH v13 17/20] dmaengine: ti: k3-udma-v2: New driver for K3
 BCDMA_V2
Thread-Index: AQHdfAlsJ4sqV5NewEKOqFWUQkeMG7dL7w4AgAnnI4A=
Date: Thu, 10 Dec 2026 05:27:25 +0000
Message-ID: <13a764b1-3572-4fc8-8f01-15d1243a9b0f@ti.com>
References: <20261124-dma-upstream-v13-v13-0-bd4251fdc6d4@ti.com>
 <20261124-dma-upstream-v13-v13-17-bd4251fdc6d4@ti.com>
 <axHpmhtX_9hYPVHU@SMW015318>
In-Reply-To: <axHpmhtX_9hYPVHU@SMW015318>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH8PR10MB6645:EE_|SN4PR10MB5574:EE_
x-ms-office365-filtering-correlation-id: ba334685-b10d-4a5f-6f9d-08df567e4620
x-ld-processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|23010399003|366016|376014|1800799024|4143699003|6133799003|261009221227099003|261021123027099003|261021121427099003|3023799007|261009223027099003|22082099003|18002099003|261102123227099003|56012099006|261022075727099003|261026121527099003|261022105027099003|261028144727099003|261026140227099003|38070700021|10067099003;
x-microsoft-antispam-message-info:
 UKGx1QSapTnF0D611sSX6pebOSfNxdW+pHGyx7vZ9oy4E1cIWarXcY/0TUYyik9VMyyKysGF9ikpm3tiTQHoe6Nl5IqqO/dnD32US+a92lN2+coXK0roasTQlYYAM2Ibq6/xHj+p3G1KltqfNUNI52LRS9FWnF0+BuAwhBnKLaZ1Hfsqo2v9T/a8ckMyt+H9TwpagWQ1o0JGPQIZJNQF9PPYSSVbRhufIH9D0AY1PtR4t8CKBQ727hSq4ZZb2a4yo1SCQdKqCnmhUROhusgq9qQ7FvgaYvtUcKmtUxKFIrfwxr9qfWqOvE37t0xWr7IGYcSAmaPf5gfrV1hVzRKft4J1v1dqVayziJvYphXPpI60AXSQsomGbsIGailSG6uldmm68NHOscN/YjN/IUCV3jBDfb1bbKlaWv2ZVQYHBeLHX9xURo0TEv6/vcjEu0UXJwkm45VQeP2/tx5wXupRhu0PUdHY6Wtnnt2TJKZCcj/41lnwXcX6xMt4hiU0lv9EdIXxD7jqgNqECqygtVZXqrqizZd6f5uVeSejLXokEHguU2UWhrXDZp6UwiE1+7qyoTn/5zudHp+9a7Qy1ZSunpVXJOMUhDv1cwOKjvqi+6o5CK3+r3p/rrPQ2dKIvgTYHzXjI5eOlna4iZvuZOx1rSfB91ZVmKpNJBdprjVjBV0EntCNSPrVicXpabdko/07n/12pDeoyCMESr2MJwlDgqnWyfkj8udPBZt06+pFePI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR10MB6645.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(376014)(1800799024)(4143699003)(6133799003)(261009221227099003)(261021123027099003)(261021121427099003)(3023799007)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022075727099003)(261026121527099003)(261022105027099003)(261028144727099003)(261026140227099003)(38070700021)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?S0dmNDZmMWNoY1NZbVdqc0JtV3o3NU9SYzN4VzZwYjhvS0tpakkyZ1RyRVcy?=
 =?utf-8?B?ZldNV1pNR0hSMWl0TzFVN3VaL0hrMklPRytKMm5tR25vQ2NNTTA5UVFlWmxv?=
 =?utf-8?B?NkJyNUVmdUdzVWdLYVM2anM2eGpTcWFFbzZZcTU2aDhOS2lEeUt4dlh0L05l?=
 =?utf-8?B?Z2hOZ29xcWNWMzVGN2V5bTc3azVKSjJvOFNsbDkxcGkyRXBReFNLa0RES050?=
 =?utf-8?B?VGdheVpUSWQ2RmJLVzc5RFljQ1dTSHBEdUlOVndOaHRCYmxnc1FjTERXbjlP?=
 =?utf-8?B?SlM4UVppOVV5bFZHSWl3SzJtZHVKUHZ6YmtCZEFqZHhXWVVBUEVWVTEwTVE4?=
 =?utf-8?B?TUY0VHdjUkdPNWdYTlVGdWV0NHBmYzh4TnJaeUZ4UG54dHd5VGZyTG5PNVht?=
 =?utf-8?B?TkQ2ZEtYcjk0SHNQNmRsSGlBL1ZOVG9PRjEyYTJsNGRVSFBYWmNZWmRSVGZh?=
 =?utf-8?B?dklFd3MzTUlYUUJyK01CdWhCWE9rSURzQUVZeGEvbkJybGEyS3p4Z1lRUSsv?=
 =?utf-8?B?R3RVdnUzYUhLVEwyTlZhTWZob2tJSGtlWDhmOGh4NW5VdFRPWk5yTDlIbFJF?=
 =?utf-8?B?SG5weXBPUFZWVXUwb0NJUVdZMzgvRUR4ZEhjRE5hak9sWHM3NDFhN1JQN2hw?=
 =?utf-8?B?N1ZyaU9EcEF4MjhidG9nU1c3Umc2MXRKelRwMkZpazlIcXpTbHlhQzk2UTlW?=
 =?utf-8?B?b0NMTFdEdHRGRFdZa1JNd3NRUlMxS0ZSTmJJV1IvTHByRiszVU5zL3k0WmND?=
 =?utf-8?B?RGlkcytjYzFLZ21IL3NhTTdyTzh5b3NhRHV2UHltREpnelVZRmpWM1QrdHBF?=
 =?utf-8?B?QVlsZ2k4c3EvdHYzcDRiLzFabi9xQkh4Zm4rOXdXQ1RPT1ZvL3BWYzcvckxF?=
 =?utf-8?B?QWgwU3l3UEVDQXpzMEg4MGsvMUpGbDBsZ1dqNUtGSXNCM1NRSDJFanJKRS9x?=
 =?utf-8?B?Yi81bkxZcDV2amhndXVIUk1lTXJMaEdhRDRaamplKzVpaCtiU0lhZ0V3ME9h?=
 =?utf-8?B?cG9BYjh4WnlJTGRVZkYxbzlnUDJpQWdhMjFQWGNvM3RWKzMrKzZETVQyZnNX?=
 =?utf-8?B?NEh2Y2gwTmZENmRUZnhKRXlJcWtJakkwQzNkWEcvRWJOWFlZZ0hBbzR6Q25P?=
 =?utf-8?B?Mzg0NG5Zbks4YTFLRWtyVVRhYlFLUEpSa0lPSStWSExMREpPWDRNZkpCeUhY?=
 =?utf-8?B?akxxaHNTZ1pabjJQL0c3NHJuZ0pmSU9sUnllNTEwczlyWm1Od0YvUjNLZWk5?=
 =?utf-8?B?SGlDWUFFY0FlQVZHY0tCWWpRUmNSUmg1djNhM3QweVMvY2xITEZrbXdobk55?=
 =?utf-8?B?Nnpwd0FpaElyUWxIZHg3S3JCNTgraEZjTmNYZUlLbExoMjFGRWFRYXh1c0ln?=
 =?utf-8?B?M1ZubzdCNGNKRkdMQWNmenM4L29oQnNkL1p0aWcrUmhnTzlRd1hITFYyUG91?=
 =?utf-8?B?RjBINll5dWQram1xejVVQkVGdEdROFBpb0ttTmtFOThReXlYZk1FQzVwdkhY?=
 =?utf-8?B?SHd5bnBCSHcybmNtTVhwanVERlpvZmppRWJHRE04OUJCRVBMNFUwRFlod2Fs?=
 =?utf-8?B?RTU4RGxzUWtyM25CRGNyaHllcVJEYkpDaFBDdDB1RmE2UTJQU1BqNUlKUlpv?=
 =?utf-8?B?Y0tWRUtjU2ExODdGKzZxaXVuY0VsWk9MZUNHc2JlQU1mM0JENERjS0xub2oz?=
 =?utf-8?B?Z3RWbzNUb1BQQUJicndFYUNYVVZrZWUxSXZuaHZRTlhudENneC9jK29VaFVY?=
 =?utf-8?B?Z2lzRXJlUlJFbTQwNXJINjBHSkszMWxtY2xiWW1ablpTQWVHb3VWTEVIdi9V?=
 =?utf-8?B?NEU4Vnc5TWQ2UVZ6ZE1odk5zYSs1RHFneE1RUTl5bzFleTZ5VmZLaDB1OVV5?=
 =?utf-8?B?c2gxb3JXOWVBajRJR3VzUVJZWlF6TkFaMzRWaklJTHRHMTdRZXl6RGxOK3lW?=
 =?utf-8?B?bEl2R1I2dm9jbDZVTW9oUlhraFF5ckRJY2dpbDZDWDNRRzE0clFXZnhDU3J0?=
 =?utf-8?B?VENHdHNpNElTNW9MdFJ0ZVVoMFVCOGwzcElCN3pEQnRYNC9WYzZLWW8xQmJt?=
 =?utf-8?B?eWwrMm95QkVPdm5wLzFWTjFUaFFMblpoZ3NIR0ZERG0wYWRubjhhbDI5blBw?=
 =?utf-8?B?NEhzRGRmYVNMZHNTbnkyam5wYkJKZGFkd0U1amVqRmxSNFE3eU5zckNvOVdB?=
 =?utf-8?B?M1p2L3dLdDM2cnB0ME4xcXZmMlJmVi9BL2xiUVNJa0VKNlN3cndIUC82bUd2?=
 =?utf-8?B?YVFINTlOWm5FcC9jclhtVmttVkZZZTU3SVpiMG9OMlNQdGNaQm90c2JPdUlI?=
 =?utf-8?Q?i96SMoMa8vik55rXCg?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <608931E0C39B5B40802ACC9C76BDAD0F@namprd10.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	JPbeTA1ZJIVICAh9NKlq2kgr2MV61S3X0SBGlpZb3DLeGa/zq9NDw/gYJlj7Hvl/EReTD6xMtXxtqGQcS0gnJAF4VVkTvzReS7fWqcciUdE+JBIggxsyanZMKeWCdK5T8u7Fr/FLga7BX0BewYSLnDI1Of2yI3maQpC54t/24eXhQfHmpReQKW+ap8121WNlRPG/f3820xSHXZpo+Czy4xJf3eoydtzumoOPvLtYNceYms5ZIqVEx5DR2E8omXuVYV09Tiu9HkCbd7ru/W+2Oef4eTiuniQkKOR0DXXOvbXpsq6uDTErTWO9GLlw1Vg1+r29YkHYriEfH9OVH7taqg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH8PR10MB6645.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ba334685-b10d-4a5f-6f9d-08df567e4620
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 05:27:25.2156
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Q/yEf3OkQR51+1YfQ33zpYJr3Mj1urFAiJE8N5kZaYlV/oj7FV06QPW9Rqv28QkZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR10MB5574
X-Proofpoint-ORIG-GUID: h8n2q-Y04ZAnZdsg-_UBEYvYuEuzwcLF
X-Authority-Analysis: v=2.4 cv=acz0Dhot c=1 sm=1 tr=0 ts=6b1a3840 cx=c_pps
 a=57vGMAxBKyli4KBmgVngpg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=_EeEMxcBAAAA:8
 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8 a=tWrABQUyoA0a1gXvyBsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: h8n2q-Y04ZAnZdsg-_UBEYvYuEuzwcLF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX3iRHwyi4iyjq
 3e0nx30XNGqBchqbPb4o3eqeJumQrlKyWfrA6A+BfD/dCt4LF7UR7sZDie1WA8L39lWe8b0kISl
 VDL0n7N8ftRo3JQS8rhrtLokz72eKfOj9MwIxEyEmllvSOQrdNmbWnZldcRQMSySb0jvZnAXwxS
 gmTH/oFlT0ZY9zJXefCSe58cuhu7tCV6+cXZK/vFKJIuCZZX1oFycEmFWoyGgnvV6fJmr65az0H
 ikCQIczFu/e5noSADqcFBqEM56BTNY0JJpMFBg24fNt9Who1yUTuMIGVt3+y785Xl4SJN64yRC9
 76xT844MP1fkRXsBAYMCCKocUtfVnYWyLdLcNKnq4u3mAT+Rf3Xjy8XauftSKbYyD0XXrSg/ZEd
 gAEozT+qvthoob7ekdbB6HfMZuy2cqVcPQaLbTcjBMvDchYWv9tOAZLohpL5OYhAlbO5UOPH2P+
 J0fjt3UUTxf3nQ6i+Bw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfXxswJJN3cUD+f
 EqOeAOeoVAzQSjJIMcNUgspgFq94it7JifeuTTB/0+HyFcH58HkZad6WXi8TuIk8p/XlJarTuZY
 lBXdqutHSW+z8NzxBDRwgRKxjo3OzUk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 suspectscore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100021

T24gMDQvMTIvMjYgMDM6NDMsIEZyYW5rIExpIHdyb3RlOg0KPiBPbiBUdWUsIE5vdiAyNCwgMjAy
NiBhdCAwNToxNToxOVBNICswNTMwLCBTYWkgU3JlZSBLYXJ0aGVlayBBZGl2aSB2aWEgQjQgUmVs
YXkgd3JvdGU6DQo+PiBbWW91IGRvbid0IG9mdGVuIGdldCBlbWFpbCBmcm9tIGRldm51bGwrcy1h
ZGl2aS50aS5jb21Aa2VybmVsLm9yZy4gTGVhcm4gd2h5IHRoaXMgaXMgaW1wb3J0YW50IGF0IGh0
dHBzOi8vYWthLm1zL0xlYXJuQWJvdXRTZW5kZXJJZGVudGlmaWNhdGlvbiBdDQo+Pg0KPj4gRnJv
bTogU2FpIFNyZWUgS2FydGhlZWsgQWRpdmkgPHMtYWRpdmlAdGkuY29tPg0KPj4NCj4+IEFkZCBz
dXBwb3J0IGZvciBCQ0RNQV9WMi4NCj4+DQo+PiBUaGUgQkNETUFfVjIgaXMgZGlmZmVyZW50IHRo
YW4gdGhlIGV4aXN0aW5nIEJDRE1BIHN1cHBvcnRlZCBieSB0aGUNCj4+IGszLXVkbWEgZHJpdmVy
Lg0KPj4NCj4+IFRoZSBjaGFuZ2VzIGluIEJDRE1BX1YyIGFyZToNCj4+IC0gQXV0b3BhaXI6IFRo
ZXJlIGlzIG5vIGxvbmdlciBhIG5lZWQgZm9yIFBTSUwgcGFpciBhbmQgQVVUT1BBSVIgYml0DQo+
PiAgICBuZWVkcyB0byBzZXQgaW4gdGhlIFJUX0NUTCByZWdpc3Rlci4NCj4+IC0gU3RhdGljIGNo
YW5uZWwgbWFwcGluZzogRWFjaCBjaGFubmVsIGlzIG1hcHBlZCB0byBhIHNpbmdsZSBwZXJpcGhl
cmFsLg0KPj4gLSBEaXJlY3QgSVJRczogVGhlcmUgaXMgbm8gSU5ULUEgYW5kIGludGVycnVwdCBs
aW5lcyBmcm9tIERNQSBhcmUNCj4+ICAgIGRpcmVjdGx5IGNvbm5lY3RlZCB0byBHSUMuDQo+PiAt
IFJlbW90ZSBzaWRlIGNvbmZpZ3VyYXRpb24gaXMgb3RoZXJ3aXNlIGhhbmRsZWQgYnkgRE1BLCBz
byBQRUVSDQo+PiAgICByZWdpc3RlciB3cml0ZXMgYXJlIG5vdCBuZWVkZWQgZm9yIFNUQVJUIC8g
UEFVU0UsIGJ1dCBhIFBFRVIgcmVnaXN0ZXINCj4+ICAgIEZMVVNIIHdyaXRlIGlzIHN0aWxsIHJl
cXVpcmVkIGR1cmluZyBURUFSRE9XTiBhcyBhIGhhcmR3YXJlDQo+PiAgICB3b3JrYXJvdW5kLg0K
Pj4gLSBVbmlmaWVkIENoYW5uZWwgU3BhY2U6IFR4IGFuZCBSeCBjaGFubmVscyBzaGFyZSBhIHNp
bmdsZSByZWdpc3Rlcg0KPj4gICAgc3BhY2UuIEVhY2ggY2hhbm5lbCBpbmRleCBpcyBzcGVjaWZp
Y2FsbHkgZml4ZWQgaW4gaGFyZHdhcmUgYXMgZWl0aGVyDQo+PiAgICBUeCBvciBSeCBpbiBhbiBp
bnRlcmxlYXZlZCBtYW5uZXIuDQo+Pg0KPj4gQWxzbywgc2luY2UgYSB2ZXJzaW9uIG1lbWJlciBp
cyBpbnRyb2R1Y2VkIGluIHRoZSBtYXRjaF9kYXRhLCBBZGQNCj4+IHZlcnNpb24gdjEgaW4gbWF0
Y2hfZGF0YSBvZiBTb0NzIHVzaW5nIHYxIERNQS4NCj4+DQo+PiBSZXZpZXdlZC1ieTogVmlnbmVz
aCBSYWdoYXZlbmRyYSA8dmlnbmVzaHJAdGkuY29tPg0KPj4gU2lnbmVkLW9mZi1ieTogU2FpIFNy
ZWUgS2FydGhlZWsgQWRpdmkgPHMtYWRpdmlAdGkuY29tPg0KPj4gLS0tDQo+PiAgIGRyaXZlcnMv
ZG1hL3RpL0tjb25maWcgICAgICAgICAgICB8ICAgMTUgKy0NCj4+ICAgZHJpdmVycy9kbWEvdGkv
TWFrZWZpbGUgICAgICAgICAgIHwgICAgMSArDQo+PiAgIGRyaXZlcnMvZG1hL3RpL2szLXVkbWEt
Y29tbW9uLmMgICB8ICAxMzIgKysrLQ0KPj4gICBkcml2ZXJzL2RtYS90aS9rMy11ZG1hLXYyLmMg
ICAgICAgfCAxMzc3ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysNCj4+ICAg
ZHJpdmVycy9kbWEvdGkvazMtdWRtYS5jICAgICAgICAgIHwgICAgOSArDQo+PiAgIGRyaXZlcnMv
ZG1hL3RpL2szLXVkbWEuaCAgICAgICAgICB8ICAxMjQgKystLQ0KPj4gICBpbmNsdWRlL2xpbnV4
L3NvYy90aS9rMy1yaW5nYWNjLmggfCAgICAzICsNCj4+ICAgNyBmaWxlcyBjaGFuZ2VkLCAxNTg2
IGluc2VydGlvbnMoKyksIDc1IGRlbGV0aW9ucygtKQ0KPj4NCj4+IGRpZmYgLS1naXQgYS9kcml2
ZXJzL2RtYS90aS9LY29uZmlnIGIvZHJpdmVycy9kbWEvdGkvS2NvbmZpZw0KPj4gaW5kZXggYTM4
OWFlMDRlYzkzMC4uZTZhMmNmMzcwNjJlNyAxMDA2NDQNCj4+IC0tLSBhL2RyaXZlcnMvZG1hL3Rp
L0tjb25maWcNCj4+ICsrKyBiL2RyaXZlcnMvZG1hL3RpL0tjb25maWcNCj4+IEBAIC00OSw2ICs0
OSwxOSBAQCBjb25maWcgVElfSzNfVURNQQ0KPj4gICAgICAgICAgICBFbmFibGUgc3VwcG9ydCBm
b3IgdGhlIFRJIFVETUEgKFVuaWZpZWQgRE1BKSBjb250cm9sbGVyLiBUaGlzDQo+PiAgICAgICAg
ICAgIERNQSBlbmdpbmUgaXMgdXNlZCBpbiBBTTY1eCBhbmQgajcyMWUuDQo+Pg0KPj4gK2NvbmZp
ZyBUSV9LM19VRE1BX1YyDQo+PiArICAgICAgIHRyaXN0YXRlICJUZXhhcyBJbnN0cnVtZW50cyBL
MyBVRE1BIHYyIHN1cHBvcnQiDQo+PiArICAgICAgIGRlcGVuZHMgb24gQVJDSF9LMyB8fCBDT01Q
SUxFX1RFU1QNCj4+ICsgICAgICAgZGVwZW5kcyBvbiBUSV9TQ0lfSU5UQV9JUlFDSElQDQo+PiAr
ICAgICAgIHNlbGVjdCBETUFfRU5HSU5FDQo+PiArICAgICAgIHNlbGVjdCBETUFfVklSVFVBTF9D
SEFOTkVMUw0KPj4gKyAgICAgICBzZWxlY3QgVElfSzNfVURNQV9DT01NT04NCj4+ICsgICAgICAg
c2VsZWN0IFRJX0szX1JJTkdBQ0MNCj4+ICsgICAgICAgc2VsZWN0IFRJX0szX1BTSUwNCj4+ICsg
ICAgICAgIGhlbHANCj4+ICsgICAgICAgICBFbmFibGUgc3VwcG9ydCBmb3IgdGhlIFRJIFVETUEg
KFVuaWZpZWQgRE1BKSB2MiBjb250cm9sbGVyLiBUaGlzDQo+PiArICAgICAgICAgRE1BIGVuZ2lu
ZSBpcyB1c2VkIGluIEFNNjJMLg0KPj4gKw0KPj4gICBjb25maWcgVElfSzNfVURNQV9DT01NT04N
Cj4+ICAgICAgICAgIHRyaXN0YXRlDQo+Pg0KPj4gQEAgLTYyLDcgKzc1LDcgQEAgY29uZmlnIFRJ
X0szX1VETUFfR0xVRV9MQVlFUg0KPj4NCj4+ICAgY29uZmlnIFRJX0szX1BTSUwNCj4+ICAgICAg
ICAgIHRyaXN0YXRlDQo+PiAtICAgICAgIGRlZmF1bHQgVElfSzNfVURNQQ0KPj4gKyAgICAgICBk
ZWZhdWx0IFRJX0szX1VETUEgfHwgVElfSzNfVURNQV9WMg0KPj4NCj4+ICAgY29uZmlnIFRJX0RN
QV9DUk9TU0JBUg0KPj4gICAgICAgICAgYm9vbA0KPj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZG1h
L3RpL01ha2VmaWxlIGIvZHJpdmVycy9kbWEvdGkvTWFrZWZpbGUNCj4+IGluZGV4IDQxYmZiYTk0
NGRjNmMuLjI5NmFhMzQyMWU3MWIgMTAwNjQ0DQo+PiAtLS0gYS9kcml2ZXJzL2RtYS90aS9NYWtl
ZmlsZQ0KPj4gKysrIGIvZHJpdmVycy9kbWEvdGkvTWFrZWZpbGUNCj4+IEBAIC0zLDYgKzMsNyBA
QCBvYmotJChDT05GSUdfVElfQ1BQSTQxKSArPSBjcHBpNDEubw0KPj4gICBvYmotJChDT05GSUdf
VElfRURNQSkgKz0gZWRtYS5vDQo+PiAgIG9iai0kKENPTkZJR19ETUFfT01BUCkgKz0gb21hcC1k
bWEubw0KPj4gICBvYmotJChDT05GSUdfVElfSzNfVURNQSkgKz0gazMtdWRtYS5vDQo+PiArb2Jq
LSQoQ09ORklHX1RJX0szX1VETUFfVjIpICs9IGszLXVkbWEtdjIubw0KPj4gICBvYmotJChDT05G
SUdfVElfSzNfVURNQV9DT01NT04pICs9IGszLXVkbWEtY29tbW9uLm8NCj4+ICAgb2JqLSQoQ09O
RklHX1RJX0szX1VETUFfR0xVRV9MQVlFUikgKz0gazMtdWRtYS1nbHVlLm8NCj4+ICAgazMtcHNp
bC1saWItb2JqcyA6PSBrMy1wc2lsLm8gXA0KPj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZG1hL3Rp
L2szLXVkbWEtY29tbW9uLmMgYi9kcml2ZXJzL2RtYS90aS9rMy11ZG1hLWNvbW1vbi5jDQo+PiBp
bmRleCBmZjVjOWFlZGFlY2YzLi40MmQ5MThjNmJhMTY4IDEwMDY0NA0KPj4gLS0tIGEvZHJpdmVy
cy9kbWEvdGkvazMtdWRtYS1jb21tb24uYw0KPj4gKysrIGIvZHJpdmVycy9kbWEvdGkvazMtdWRt
YS1jb21tb24uYw0KPj4gQEAgLTE3OCw4ICsxNzgsMTMgQEAgYm9vbCB1ZG1hX2lzX2Rlc2NfcmVh
bGx5X2RvbmUoc3RydWN0IHVkbWFfY2hhbiAqdWMsIHN0cnVjdCB1ZG1hX2Rlc2MgKmQpDQo+PiAg
ICAgICAgICAgICAgdWMtPmNvbmZpZy5kaXIgIT0gRE1BX01FTV9UT19ERVYgfHwgISh1Yy0+Y29u
ZmlnLnR4X2ZsYWdzICYgRE1BX1BSRVBfSU5URVJSVVBUKSkNCj4+ICAgICAgICAgICAgICAgICAg
cmV0dXJuIHRydWU7DQo+Pg0KPj4gLSAgICAgICBwZWVyX2JjbnQgPSB1ZG1hX3RjaGFucnRfcmVh
ZCh1YywgVURNQV9DSEFOX1JUX1BFRVJfQkNOVF9SRUcpOw0KPj4gLSAgICAgICBiY250ID0gdWRt
YV90Y2hhbnJ0X3JlYWQodWMsIFVETUFfQ0hBTl9SVF9CQ05UX1JFRyk7DQo+PiArICAgICAgIGlm
ICh1Yy0+dWQtPm1hdGNoX2RhdGEtPnZlcnNpb24gPT0gSzNfVURNQV9WMSkgew0KPj4gKyAgICAg
ICAgICAgICAgIHBlZXJfYmNudCA9IHVkbWFfdGNoYW5ydF9yZWFkKHVjLCBVRE1BX0NIQU5fUlRf
UEVFUl9CQ05UX1JFRyk7DQo+PiArICAgICAgICAgICAgICAgYmNudCA9IHVkbWFfdGNoYW5ydF9y
ZWFkKHVjLCBVRE1BX0NIQU5fUlRfQkNOVF9SRUcpOw0KPj4gKyAgICAgICB9IGVsc2Ugew0KPj4g
KyAgICAgICAgICAgICAgIHBlZXJfYmNudCA9IHVkbWFfY2hhbnJ0X3JlYWQodWMsIFVETUFfQ0hB
Tl9SVF9QRVJJUEhfQkNOVF9SRUcpOw0KPj4gKyAgICAgICAgICAgICAgIGJjbnQgPSB1ZG1hX2No
YW5ydF9yZWFkKHVjLCBVRE1BX0NIQU5fUlRfQkNOVF9SRUcpOw0KPj4gKyAgICAgICB9DQo+IHVz
ZSBjYWxsYmFjayBvdGhlciBtZXRob2QsIGRvbid0IGNoZWNrIEszX1VETUFfVjEsIGluY2FzZSBW
PG4+IGNoYW5nZSBhZ2Fpbg0KPiB0byBtYWtlIGNvbXBhcmUgY29tcGxleC4NCj4NCj4+ICAgICAg
ICAgIC8qIFRyYW5zZmVyIGlzIGluY29tcGxldGUsIHN0b3JlIGN1cnJlbnQgcmVzaWR1ZSBhbmQg
dGltZSBzdGFtcCAqLw0KPj4gICAgICAgICAgaWYgKHBlZXJfYmNudCA8IGJjbnQpIHsNCj4+IEBA
IC0zMjYsNiArMzMxLDcgQEAgdWRtYV9wcmVwX3NsYXZlX3NnX3RyKHN0cnVjdCB1ZG1hX2NoYW4g
KnVjLCBzdHJ1Y3Qgc2NhdHRlcmxpc3QgKnNnbCwNCj4+ICAgICAgICAgIHNpemVfdCB0cl9zaXpl
Ow0KPj4gICAgICAgICAgaW50IG51bV90ciA9IDA7DQo+PiAgICAgICAgICBpbnQgdHJfaWR4ID0g
MDsNCj4+ICsgICAgICAgdTMyIGV4dHJhX2ZsYWdzID0gMDsNCj4+ICAgICAgICAgIHU2NCBhc2Vs
Ow0KPj4NCj4+ICAgICAgICAgIC8qIGVzdGltYXRlIHRoZSBudW1iZXIgb2YgVFJzIHdlIHdpbGwg
bmVlZCAqLw0KPj4gQEAgLTM0OSw2ICszNTUsMTYgQEAgdWRtYV9wcmVwX3NsYXZlX3NnX3RyKHN0
cnVjdCB1ZG1hX2NoYW4gKnVjLCBzdHJ1Y3Qgc2NhdHRlcmxpc3QgKnNnbCwNCj4+ICAgICAgICAg
IGVsc2UNCj4+ICAgICAgICAgICAgICAgICAgYXNlbCA9ICh1NjQpdWMtPmNvbmZpZy5hc2VsIDw8
IEszX0FERFJFU1NfQVNFTF9TSElGVDsNCj4+DQo+PiArICAgICAgIC8qDQo+PiArICAgICAgICAq
IEJDRE1BIFYyIHN0YWxscyBhbmQgc3RvcHMgcHJvY2Vzc2luZyBmdXJ0aGVyIFRScyBpZiBhIFRS
J3MgSUNOVDANCj4+ICsgICAgICAgICogaXMgbm90IGEgbXVsdGlwbGUgb2YgMTYgYnl0ZXMuIFNl
dHRpbmcgRU9QIG9uIGV2ZXJ5IFRSIChub3QganVzdA0KPj4gKyAgICAgICAgKiB0aGUgbGFzdCBv
bmUpIGF2b2lkcyB0aGF0IHN0YWxsIGNvbmRpdGlvbi4gSW50ZW50aW9uYWwsIG5vdCBhIGJ1Zy4N
Cj4+ICsgICAgICAgICovDQo+PiArICAgICAgIGlmICh1Yy0+dWQtPm1hdGNoX2RhdGEtPnR5cGUg
PT0gRE1BX1RZUEVfQkNETUEgJiYNCj4+ICsgICAgICAgICAgIHVjLT51ZC0+bWF0Y2hfZGF0YS0+
dmVyc2lvbiA9PSBLM19VRE1BX1YyICYmDQo+IEFkZCBuZXcgZmllbGQgYXQgbWF0Y2hfZGF0YSwg
dG8gYXZvaWQgY29tcGxleCBjaGVjayBhbmQgZGlyZWN0IHVzZQ0KPg0KPiAJZXh0cmFfZmxhZ3Mg
PSB1Yy0+dWQtPm1hdGNoX2RhdGEtPmV4dHJhX2ZsYWdzOw0KPg0KPiBjaGVjayBvdGhlcnMsIGF2
b2lkIGRpcmVjdCBjaGVjayB2ZXJzaW9uIG51bWJlcg0KDQpIaSBGcmFuaywNCg0KbWF0Y2hfZGF0
YS0+dmVyc2lvbiB3YXMgYWRkZWQgaW4gdjUgdG8gcmVwbGFjZSBzY2F0dGVyZWQgY29uZGl0aW9u
YWxzLCBwZXINCnJldmlldyBmZWVkYmFjayBhdCB0aGF0IHRpbWUgKHY0IHRvIHY1LCB2NSB0byB2
NiBjaGFuZ2Vsb2dzKS4gSXQgaXMgbm93IHRoZQ0Kc2luZ2xlIG1lY2hhbmlzbSB1c2VkIGFjcm9z
cyB0aGUgc2VyaWVzLiBJIHdvdWxkIHJhdGhlciBub3QgYWRkIGEgZmxhZyBvcg0KY2FsbGJhY2sg
cHJlZW1wdGl2ZWx5IHdpdGhvdXQgYSBjb25jcmV0ZSBuZWVkLiBIYXBweSB0byByZXZpc2l0IGlm
IGEgdjMgDQpsYXRlcg0KbmVlZHMgYmVoYXZpb3IgdGhhdCBkb2VzIG5vdCBmaXQgdmVyc2lvbiBj
bGVhbmx5Lg0KDQotIEthcnRoZWVrDQoNCj4NCj4gRnJhbmsNCg0KDQo=
