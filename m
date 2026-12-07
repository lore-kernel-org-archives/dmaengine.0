Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796640324;
	b=FFsadTFQOkj7mdZAeVQnJq3VxNUQC9liUaaY16up/fI5zvVh7sfhFGuwvvvuPkUFZDzC
	 F2GZAH7x+063XHFe4A5fY0BGFdNiqkUblyNjLor/BuTrrfWPOyH5XPJp8BRXmOyd+m7aA
	 mK8oSJ43068sD/o6ImUZJJiQHew+8PrG8rMy519QkTALMhPjSnhgI6OqrJOxlYHex9375
	 Bjvhh0uS/znrBgnS/FPlzjyluHmCzxwedXcp3ePrzdNakLZqmWmvL9gy7Nskt/+bFVwe0
	 fIvoaJ6oVtw/0DeZFTw0zr4OXzoXAL88sDa+QoxHTLtvbogHYisYQ7zSWyNA974CijQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640324;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=23Lrrxag1KnDLeHgUgxc0/bOljOGGYisUmtgLyYi3rI=;
	b=vtnPo4Wy97jtQKx+s47h5fwY8IDgjXEFhNKEbuUK8L1TRjuOo7thz7Xg8AQRZmypKvYQ
	 OfMjTatle8s84hitu3I0IUqJ809XcFN8jHWVqeLI2mZ8/2QqTbXEE7LSlVGfW25EBNfMM
	 Aqmlt3Be62+OnlZ9XEnvMRa1vyr69FEMNbMgPrvxDrn8AfVGLypSYU4O/WVmT+5UYArxf
	 AAF7VcivH53JODzF6ZzieoTBX2OK5ho35pKsnaMAljuNUeTf6ag54nsJJcRNKFYUHyz/9
	 9en7lZ3/IA+EgyLgo/RnPUpsrZqGzHXb1WoKPNch7S0ayuceuHHQko9F4m2FqMyeqOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="Z8/Ac+Cj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.12
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010012.outbound.protection.outlook.com [52.101.56.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41369606A31D;
	Mon,  7 Dec 2026 10:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41369606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Z8/Ac+Cj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cxhUe6aa8MwJdOa8/RxqXNIlM2xFCblusGR3ORwb4C5uscFFMnC/FO/LFF8M6B0WL9U+tiPo1t95zhDQyWenqGcxNNhH0sJy0oSzVwqApXaiIz9ks3z0x5P0RPrQrOq40Hbc7rWGf+f3E0vrZ68wItQx54hOd25IchVUXANwl9brfFLPyAfjMZ2NpFuxi1hXrobZDULiHpdPz028pzRL5uNjfv1rA+6MqRRjOnZLS2VATb0vwYEyiI2Nd7yrPw9A6ddc1JIeW7993yc03t57szVTjKfftiEWyhK5P2hUI4IhxxRgkuQX2dsv2yD2O6Elw4atBJ9mWGrosKHUwjqqqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=23Lrrxag1KnDLeHgUgxc0/bOljOGGYisUmtgLyYi3rI=;
 b=knscZu9zWvyhiTSy1lcTpSDV3ub0PHRVYvV/SCxi1CBsbJFx455kPlgETVYcGIARSxW43GAMcM7KUEOcHyE6h9pnemyOFe/zi39gxUGYhySBP1MNIR30MpXPVidZGrmHwwcEUib2h/fuqMt2ZSC1vblruRjXGvihE306Q9Z98ZTbpshdtJluRIpp3d9qvZWC2itBVCd79wYlUaKHij/0IHP4zy3ojkbZYg6TgXnjqHnyVrQWHUHDmvx33KASbpRX+az2KdQlPpHoguo4aOe9OB5iNenb6J6Rj7pEeV2jGfVRYgl5UXbPP8SELPSeLCvxaYo255z4OyTIJBn7sgmJIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=23Lrrxag1KnDLeHgUgxc0/bOljOGGYisUmtgLyYi3rI=;
 b=Z8/Ac+CjVRJ3oBtKlIJ6ss0Rd/4rg1+J/NlxF7XXsYLiUZzXVhiPwENhKBo/UEBKKFT6aWCwLmUBte+1dkpTyEV8z/P0heyBwb1RDoNQe/QMWH+EiS1ttBzLlNuoJFPuDnomfiJdTIEG4fJFZGCcZojLOxFoHsruBUwk2zr1UWk=
Received: from BN9PR12MB5259.namprd12.prod.outlook.com (2603:10b6:408:100::17)
 by IA4PR12MB287555.namprd12.prod.outlook.com (2603:10b6:207:14e::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:45:20 +0000
Received: from BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed]) by BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:45:20 +0000
From: "Garg, Shivank" <shivankg@amd.com>
To: "ravis.opensrc@gmail.com" <ravis.opensrc@gmail.com>,
	"daniel1.byrne@intel.com" <daniel1.byrne@intel.com>
CC: "linux-mm@kvack.org" <linux-mm@kvack.org>, "xuezhengchu@huawei.com"
	<xuezhengchu@huawei.com>, "ying.huang@linux.alibaba.com"
	<ying.huang@linux.alibaba.com>, "sj@kernel.org" <sj@kernel.org>,
	"pravintamkhane@google.com" <pravintamkhane@google.com>,
	"shakeel.butt@linux.dev" <shakeel.butt@linux.dev>, "riel@surriel.com"
	<riel@surriel.com>, "joshua.hahnjy@gmail.com" <joshua.hahnjy@gmail.com>,
	"david@kernel.org" <david@kernel.org>, "mhocko@suse.com" <mhocko@suse.com>,
	"aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>, "rientjes@google.com"
	<rientjes@google.com>, "hannes@cmpxchg.org" <hannes@cmpxchg.org>,
	"kinseyho@google.com" <kinseyho@google.com>, "kmanaouil.dev@gmail.com"
	<kmanaouil.dev@gmail.com>, "tj@kernel.org" <tj@kernel.org>,
	"weixugc@google.com" <weixugc@google.com>, "liam@infradead.org"
	<liam@infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "gourry@gourry.net" <gourry@gourry.net>,
	"vinicius.gomes@intel.com" <vinicius.gomes@intel.com>, "Rao, Bharata Bhasker"
	<bharata@amd.com>, "byungchul@sk.com" <byungchul@sk.com>, "djbw@kernel.org"
	<djbw@kernel.org>, "dave.jiang@intel.com" <dave.jiang@intel.com>,
	"rppt@kernel.org" <rppt@kernel.org>, "willy@infradead.org"
	<willy@infradead.org>, "surenb@google.com" <surenb@google.com>,
	"fvdl@google.com" <fvdl@google.com>, "matthew.brost@intel.com"
	<matthew.brost@intel.com>, "Lynch, Nathan" <Nathan.Lynch@amd.com>,
	"jhubbard@nvidia.com" <jhubbard@nvidia.com>, "peterx@redhat.com"
	<peterx@redhat.com>, "yiannis@zptcorp.com" <yiannis@zptcorp.com>,
	"michael.day@amd.com" <michael.day@amd.com>, "rakie.kim@sk.com"
	<rakie.kim@sk.com>, "Frank.Li@kernel.org" <Frank.Li@kernel.org>,
	"dave@stgolabs.net" <dave@stgolabs.net>, "apopple@nvidia.com"
	<apopple@nvidia.com>, "ziy@nvidia.com" <ziy@nvidia.com>, "vbabka@kernel.org"
	<vbabka@kernel.org>, "tejavojjala@google.com" <tejavojjala@google.com>,
	"ljs@kernel.org" <ljs@kernel.org>, "dave.hansen@intel.com"
	<dave.hansen@intel.com>, "Frank.li@nxp.com" <Frank.li@nxp.com>,
	"akpm@linux-foundation.org" <akpm@linux-foundation.org>, "vkoul@kernel.org"
	<vkoul@kernel.org>, "nifan.cxl@gmail.com" <nifan.cxl@gmail.com>,
	"jic23@kernel.org" <jic23@kernel.org>, "dmaengine@vger.kernel.org"
	<dmaengine@vger.kernel.org>
Subject: Re: [RFC PATCH 06/10] mm/migrate: keep folios with private data off
 the batch copy
Thread-Topic: [RFC PATCH 06/10] mm/migrate: keep folios with private data off
 the batch copy
Thread-Index: AQHdgZ77kl3BtVHdWEGOxAw6nlkDmbdRbNyA
Date: Mon, 7 Dec 2026 10:45:20 +0000
Message-ID: <1fc5bf25de84fcc004541b683ac16e9ab130d356.camel@amd.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
	 <20261201141259.2124188-7-daniel1.byrne@intel.com>
In-Reply-To: <20261201141259.2124188-7-daniel1.byrne@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN9PR12MB5259:EE_|IA4PR12MB287555:EE_
x-ms-office365-filtering-correlation-id: d22ac0ba-7bd0-41b2-ccba-08df544f307c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|18002099003|22082099003|38070700021|10067099003|261102123227099003|56012099006|261021121427099003|261009223027099003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 jJsVYjaUfz/0zjn9tYBiWyb5MGGT5lqrXdbP+H5CpvChO0mrFRMSYF8oQV5pqEbZTAKezT6PKsH6kxH/tuMgcpcb0youuJIxzGcKN1df6PUl5N+C2Dkn3uGNdy6Fjqd99yjEZOfMugrOIO384IZwe5GN1fyn2VNIgeHj98o6e025jjBsFvraYxlhb+lb6bnXSUTC63QrSoY32ZEu8K1TFJPjj/tCV2m8X85vaG6oGeZCELj/1FOMyHZS3x9/quYmEVEOEg262ptMaaJZPdU1K5tbhouIX2iwLYKDrtO4y/AiifkDx703gx9emeq1SL/sW+LUWZos6QvpAT+U1lrpZyBHf4dkMyCV3mC9DYkOQoqUY8jjYm59yLxjWASSN9U/RifbCKJtVavIDHv3uE9wWsNYwwDXKPwpTxheJEJZxRZ8Fwgq90bb1MntyK3pUIlPRx/us7lobMOTUbXyb3xNq4GBDFsXy2coS45EnB0IqDVQl+wvLUgkkZEuM/CZ2+nyJBEIBZ4AcvDJ3W021oFJmB6JHvotb+JDZk+CqRHuTPFrmK/Zez/1M20xey8VreFWDocWPeog39rVi/sMuQhi0A6bLmRryHrve7sO8ZCVvsujR1kgV8Z0fPDdFAMnwq4j5wiyOzi1Qy6NCf3FPL3xqlOoKsI09Fci4SHpMQ+4or7O+jzkRKkRbwXjhm3APcIqdP/agSiqPEIJ4zSUMTvHsC5Qb/pOTLPArBkmDsRtSro=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR12MB5259.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(18002099003)(22082099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261021121427099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZHlBZWVmNlVpQzJFN1djc0RqaFVwTWxxS0xHV2JmTWRjWmVrN3ZsZExHN3ds?=
 =?utf-8?B?dW9sV3hPaHhKVmQ4elJHdUJob2NQMzFheDJDMHFoOHF5M1RBcTZOTWNTbm56?=
 =?utf-8?B?dEJYQWRDS3lYalRZRXBtMW5NN0ZUbHgvdXdDOVY1cCs3N3JaSVNNdHFrb09U?=
 =?utf-8?B?NklpaitlRFRHM1pKSWRibXpINUluODkzc2ppZERGL2pyZ043c2FsRlFYRHBS?=
 =?utf-8?B?YXhmcjVIbXpFY2VZL3pTSW5NZFVua2dQYzRXM0tuNGxKSGlBMmZ6QUkyeTRQ?=
 =?utf-8?B?d3VSU3F4aCtPcnlFZUh4SDVDWmM0L0t3bGxSVG1sK3l2THgwaUxQaW04Wk9B?=
 =?utf-8?B?QVlUZExndzVsWkNoUDJTTnNQSmdNU2RBNkRuQ1RUQlU4dWVCNVprclQzN0FL?=
 =?utf-8?B?T3BiV25kNmM5YmQ5R3lJUHlEWFlUU3JpNXJjYnI1dFZPWmUvVWhIT2t6VnQw?=
 =?utf-8?B?S2dnNUFzbG1NSS9qalJ1Zi92SytOSjRIYld4bisvSlJZOUxyeHBxc0dlenE4?=
 =?utf-8?B?Y09EeStyUDM1Tkw4aHVsanVzMWN4dkg0T1UyNUlmMmkyU2NqbWs1T3ovZHJs?=
 =?utf-8?B?c1Y0Y1B5bDhNVzV5bG1QSVViSFJWYi9wc3U4bXVMdHNLQXdYY1JaaWRGd3VB?=
 =?utf-8?B?Uy9KZ0R5V0dyZlZNWkxoYlpTVGFtSFR4dTZ4Y1ZUK21OTkEwclBpZFdxb0Nn?=
 =?utf-8?B?eWk5VkIvZnFVc3FhbjVsOHd2YzBLek1QT2k1ZGpoUEs4Y25hTCtiN20reVJD?=
 =?utf-8?B?c1EvL1lUZjVpOEVQT0FGNDZEWmUwb0lVMTdIWmdqVDZOb1E3MklSeGRYaWZa?=
 =?utf-8?B?L0dNWFVzZ3E2VGpiVDN5ekhrTHVoKzJqK0JNdm9tSUZvS2oydXRZMDFoOFR1?=
 =?utf-8?B?TFJxR2pNSEh3SldnbGF3ODI3b2p1SHcvTXpuY09IN2w3U3czT1pINCtEVFRS?=
 =?utf-8?B?K1gwZkFxNnhWMVZEci9LWDlwZEw0Y0RVNWJaQ3QzbWZFU212UkFEbXNPd1dh?=
 =?utf-8?B?eFZiVmh6TnUySm11NjU2L29iNWU2aFducGxrTUNkTnoyaTY5bnlEVUxwOFp5?=
 =?utf-8?B?eStxRlVMaTJUM3R3VGxDYkw4Uk9sRHpKT2o1bWNHbnNxb05DYnZOV1h4N1lN?=
 =?utf-8?B?QkdPUWlFSTNKbmg5T3B5VmFRTjIxSFlhWHFUUll5bHRGcWZkN2QrR0dIRnJm?=
 =?utf-8?B?UXAyelZ4UXNtS3Qyc3VUdGhiOUxad2FKZy8rcElWTlgvTGUxRWtHVHYzS3hw?=
 =?utf-8?B?V0t2SlNnbDZCK2U4RDZUS3JXbCtIdDNTMzVNc05uUEh1eVJsWlBjMnk1N0Fy?=
 =?utf-8?B?N1JuR0pPRzdqN3ZjSnhQWGtNaUZkYjhETjBpUVpiazFFRVpEQTBoUEhQNUZQ?=
 =?utf-8?B?T3VLaFNPcW9KbFBHZHpEUU54UGtIbHlKSXRwLzdIU3BPbW0xbCtYRTFhc1Ru?=
 =?utf-8?B?VVJuY0tHeGl6VUUyeGRtQ1R2SzRQNUFvYUV0UTRHV0cxMHlmenRiSWtQRVBa?=
 =?utf-8?B?NTN0WERML3p5aC9IWjJRcGhiV1FMNmpzYVhwZUJkSEphbi92cy9nS0kwdUtV?=
 =?utf-8?B?c09nWmVKY01jSnRjVXVZTm1rcTU4MHN4WUdTTmhpejh2TVFHNXdrUGtIYVZk?=
 =?utf-8?B?d3BwcTNoN2c3dm5lNngrTFExMElKV2lBam5YeC9Ea2wyMTU0dklSREZvc3RO?=
 =?utf-8?B?aUxYVGxFNGFaOVhrSWtyZ1diUUI1YTMvSS81bUJKLzZ5bUVpb3V4bnN4TFV1?=
 =?utf-8?B?ZFl3bTBuUUZ3alpqamNEaFRKbEhObDY3RG9JclQwLzhHL3RxckRrMExZOGho?=
 =?utf-8?B?K3kwYTRBS3hKMXZHa1E5ZWc1VVZLU0lJdm1KRlRDWTljMmlsbTZIa1QwR2JO?=
 =?utf-8?B?M0lyUTBZUllGSmdRNk8rUjZkNVYyNjMwOVdzRHp3aVcwS29jL0RFZXhmOXNC?=
 =?utf-8?B?N2l5UEdxUU1sQTBwcllycERlQ0N4eTM0Qk5Za1h6ZThGbWc4WXNiRGRNN0RN?=
 =?utf-8?B?M1ptYWZVaWlFWlpYSE1LZHY1bUZJMktJT3lPUkw3WVVrZTNTZUVGY3M1Ynoz?=
 =?utf-8?B?UnlkS1ppWHNxNGhKNCtVd3dGTXFuRUM0Y1J3bmUwUnpENXFobjlWWTAxdHdI?=
 =?utf-8?B?b0RLSmppSE5VZ1plcEdpYjZNS2tlbXNzUjVNV0pDbXVMQ1pPTGh0Z2wzdmJ3?=
 =?utf-8?B?b3dyU0dYTXhHN3h5VHY5TlJMSWdiVG0vdldqN1NvRWxSdmw1S3FGOVFaWmht?=
 =?utf-8?B?aVYxbDdsTHQva1VKOVRsTTVab0pkQnVzSzBpbjJSQi9QM2pmYkYyMHczaWha?=
 =?utf-8?B?aHVjcGxEY0VqYjg1cjN6TGhIWDRJRUVUV1gvTXR5L1ZqRHBkS05IQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B43A47F162A36D42A5E17325AC0AEF38@namprd12.prod.outlook.com>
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
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN9PR12MB5259.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d22ac0ba-7bd0-41b2-ccba-08df544f307c
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 10:45:20.1929
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7Wii8Wtcf+UVuwmyoUbJHSTN2Ag/Yg4K3lIes9OijAnUETxp1k56dKd1UkT/gQXUNKlgb5BKqTp2kG+aQpKVCQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB287555

T24gVHVlLCAyMDI2LTEyLTAxIGF0IDA2OjEyIC0wODAwLCBEYW5pZWwgQnlybmUgd3JvdGU6DQo+
IFRoZSBiYXRjaCBwYXRoIGNvcGllcyBhIGZvbGlvIGFmdGVyIGl0IGlzIHVubWFwcGVkIGFuZCBi
ZWZvcmUgdGhlIG1vdmUNCj4gcGhhc2UuIEJ1ZmZlciBoZWFkcyBhcmUgd3JpdHRlbiB0aHJvdWdo
IHdpdGhvdXQgYSBmb2xpbyByZWZlcmVuY2UsIGFuZA0KPiBfX2J1ZmZlcl9taWdyYXRlX2ZvbGlv
KCkga2VlcHMgc3VjaCB3cml0ZXJzIG91dCBvbmx5IGluIHRoZSBtb3ZlIHBoYXNlLA0KPiBhZnRl
ciBhIGJhdGNoZWQgY29weSBoYXMgYWxyZWFkeSBydW4uIFRoZSBkZXN0aW5hdGlvbiBjYW4gdGhl
biBtaXNzIGENCj4gd3JpdGUuIE90aGVyIHVzZXJzIG9mIGZvbGlvLT5wcml2YXRlIGhhdmUgbWln
cmF0ZV9mb2xpbygpIGNhbGxiYWNrcyB3aXRoDQo+IGNoZWNrcyBvZiB0aGVpciBvd24sIGFuZCBh
IGNvcHkgbWFkZSBhaGVhZCBvZiB0aGVtIGJ5cGFzc2VzIHRob3NlIHRvby4NCj4gDQo+IFJlZnVz
ZSB0aGUgYmF0Y2ggY29weSBmb3IgYSBmb2xpbyB0aGF0IGhhcyBwcml2YXRlIGRhdGEgYXR0YWNo
ZWQsIGFuZA0KPiBmb3Igb25lIHdob3NlIG1hcHBpbmcgbWlncmF0ZXMgdGhyb3VnaCBhIGNhbGxi
YWNrIG90aGVyIHRoYW4NCj4gbWlncmF0ZV9mb2xpbygpLCBmaWxlbWFwX21pZ3JhdGVfZm9saW8o
KSBhbmQgdGhlIHR3byBidWZmZXIgaGVhZCBvbmVzLg0KPiBTdWNoIGEgZm9saW8gdGFrZXMgdGhl
IHBlci1mb2xpbyBjb3B5IGluIHRoZSBtb3ZlIHBoYXNlLCBhcyBiZWZvcmUgdGhlDQo+IGJhdGNo
IHBhdGguDQo+IA0KPiBUaGlzIGlzIGEgZml4IHRvICJtbS9taWdyYXRlOiBhZGQgYmF0Y2gtY29w
eSBwYXRoIGluDQo+IG1pZ3JhdGVfcGFnZXNfYmF0Y2giIGFuZCBpcyBtZWFudCB0byBiZSBmb2xk
ZWQgaW50byBpdC4NCj4gDQo+IFNpZ25lZC1vZmYtYnk6IERhbmllbCBCeXJuZSA8ZGFuaWVsMS5i
eXJuZUBpbnRlbC5jb20+DQo+IA0KPiANCg0KQWdyZWVkLiB0aGFua3MuIEknbGwgdXNlIGl0IGFu
ZCB0YWtlIGNhcmUgb2YgU2FzaGlrbyBjb21tZW50Lg0KDQo+IC0tLQ0KPiBBIGZpeCB0byBwYXRj
aCAyLiBGb3IgZm9sZGluZyBpbnRvIHY3Lg0KPiANCj4gIG1tL21pZ3JhdGUuYyB8IDI0ICsrKysr
KysrKysrKysrKysrKysrKysrKw0KPiAgMSBmaWxlIGNoYW5nZWQsIDI0IGluc2VydGlvbnMoKykN
Cj4gDQo+IGRpZmYgLS1naXQgYS9tbS9taWdyYXRlLmMgYi9tbS9taWdyYXRlLmMNCj4gaW5kZXgg
Nzk5NzAxNzBhNTNhLi5lNTg0YzM3NzY2MTggMTAwNjQ0DQo+IC0tLSBhL21tL21pZ3JhdGUuYw0K
PiArKysgYi9tbS9taWdyYXRlLmMNCj4gQEAgLTE3MjIsMTAgKzE3MjIsMzQgQEAgc3RhdGljIGlu
dCBtaWdyYXRlX2h1Z2V0bGJzKHN0cnVjdCBsaXN0X2hlYWQgKmZyb20sIG5ld19mb2xpb190IGdl
dF9uZXdfZm9saW8sDQo+IA0KPiAgc3RhdGljIGJvb2wgZm9saW9fY2FuX2JhdGNoX2NvcHkoc3Ry
dWN0IGZvbGlvICpmb2xpbykNCj4gIHsNCj4gKyAgICAgICBzdHJ1Y3QgYWRkcmVzc19zcGFjZSAq
bWFwcGluZzsNCj4gKw0KPiAgICAgICAgIC8qIG1vdmFibGVfb3BzIHBhZ2VzIGhhdmUgYSBzZXBh
cmF0ZSBtaWdyYXRpb24gcGF0aCAqLw0KPiAgICAgICAgIGlmICh1bmxpa2VseShwYWdlX2hhc19t
b3ZhYmxlX29wcygmZm9saW8tPnBhZ2UpKSkNCj4gICAgICAgICAgICAgICAgIHJldHVybiBmYWxz
ZTsNCj4gDQo+ICsgICAgICAgLyoNCj4gKyAgICAgICAgKiBCdWZmZXIgaGVhZHMgYXJlIHdyaXR0
ZW4gdGhyb3VnaCB3aXRob3V0IGEgZm9saW8gcmVmZXJlbmNlLCBhbmQNCj4gKyAgICAgICAgKiBf
X2J1ZmZlcl9taWdyYXRlX2ZvbGlvKCkga2VlcHMgc3VjaCB3cml0ZXJzIG91dCBvbmx5IGluIHRo
ZSBtb3ZlDQo+ICsgICAgICAgICogcGhhc2UsIGFmdGVyIGEgYmF0Y2hlZCBjb3B5IHdvdWxkIGFs
cmVhZHkgaGF2ZSBydW4uIE90aGVyIHVzZXJzDQo+ICsgICAgICAgICogb2YgZm9saW8tPnByaXZh
dGUgaGF2ZSBtaWdyYXRlX2ZvbGlvKCkgY2FsbGJhY2tzIHdpdGggY2hlY2tzIG9mDQo+ICsgICAg
ICAgICogdGhlaXIgb3duIHRoYXQgYSBjb3B5IG1hZGUgYWhlYWQgb2YgdGhlbSB3b3VsZCBieXBh
c3MgYXMgd2VsbC4NCj4gKyAgICAgICAgKi8NCj4gKyAgICAgICBpZiAoZm9saW9faGFzX2F0dGFj
aGVkX3ByaXZhdGUoZm9saW8pKQ0KPiArICAgICAgICAgICAgICAgcmV0dXJuIGZhbHNlOw0KPiAr
DQo+ICsgICAgICAgbWFwcGluZyA9IGZvbGlvX21hcHBpbmcoZm9saW8pOw0KPiArICAgICAgIGlm
IChtYXBwaW5nKSB7DQo+ICsgICAgICAgICAgICAgICBjb25zdCBzdHJ1Y3QgYWRkcmVzc19zcGFj
ZV9vcGVyYXRpb25zICphX29wcyA9IG1hcHBpbmctPmFfb3BzOw0KPiArDQo+ICsgICAgICAgICAg
ICAgICBpZiAoYV9vcHMtPm1pZ3JhdGVfZm9saW8gJiYNCj4gKyAgICAgICAgICAgICAgICAgICBh
X29wcy0+bWlncmF0ZV9mb2xpbyAhPSBtaWdyYXRlX2ZvbGlvICYmDQo+ICsgICAgICAgICAgICAg
ICAgICAgYV9vcHMtPm1pZ3JhdGVfZm9saW8gIT0gZmlsZW1hcF9taWdyYXRlX2ZvbGlvICYmDQo+
ICsgICAgICAgICAgICAgICAgICAgYV9vcHMtPm1pZ3JhdGVfZm9saW8gIT0gYnVmZmVyX21pZ3Jh
dGVfZm9saW8gJiYNCj4gKyAgICAgICAgICAgICAgICAgICBhX29wcy0+bWlncmF0ZV9mb2xpbyAh
PSBidWZmZXJfbWlncmF0ZV9mb2xpb19ub3JlZnMpDQo+ICsgICAgICAgICAgICAgICAgICAgICAg
IHJldHVybiBmYWxzZTsNCj4gKyAgICAgICB9DQo+ICsNCj4gICAgICAgICAvKg0KPiAgICAgICAg
ICAqIE9ubHkgYmF0Y2ggd2hlbiByZWZjb3VudCBtYXRjaGVzIHRoZSBleHBlY3RlZCByZWZjb3Vu
dC4NCj4gICAgICAgICAgKiBPdGhlcndpc2UgYSBHVVAgaG9sZGVyIGNvdWxkIG1vZGlmeSBzcmMg
YmV0d2VlbiB0aGUNCj4gLS0NCj4gMi40My4wDQo=
