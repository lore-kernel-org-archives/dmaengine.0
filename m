Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649733;
	b=tmarf46BeJsLGjhJzdn4e0fl/h7wLnW2s47YRzbaJMBAIH2x6Xj7lHaBh8IB57tghMph
	 CkJCQiy/D14z9Qg7wULXiaSYGtnnAYhsSm6Uv/cJo5qkjXgd5unfVogu4f+8s2+gd4bWA
	 rtZ6rI6d8XAYMaetNXlxfy2+NStOm6inzoLU4jl0UM7Tf/ZA0F5zIFd5RIykjUwXF8f0g
	 CzVYfefcjj56URsmj8WmOerbY6KY0N4mSkwpi/2ZtJmTGOqhASPsYSnW75v/srL40BScu
	 kgJts2lUrxFG0mWM8f+JEljoMtUwQyJyDhswYDAC9qBdSs4oM0XsPwyNROJ55g3Cu9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649733;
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
	bh=PkqLRn8AYKrnBIeHV7eZvV8dbVZrEWvj032JZo6MhcA=;
	b=4ZDQhxzBk+1rBjj0+Zo2RWiwmgkrBwgXXmh5QZ/PguJQD6t7aOG24rnGa7YFTLwLC165
	 iMf3DuvHX8E/XZ8s+7IhE8BQUuHG0uf1UKDvDCK3Ddk44/1fulfLhEM65kK7FviIxsZzE
	 ZUeUcOdJ/67JYMQniUgNj8T4WyGqJYkk06k96OQGgHc38xzn7zRj5L58okqYsS3qGScjl
	 DdbdpXUNNiC2AV8kWYOJh0VVa+hnDK7oHkyB+E9E0SA+OJthSDgU2r62mq1SAz/cN9liL
	 bBXvPUoVs1pWjCJI6rofMnfwqvKrGs1AUP2aOuLtieQHJQc31hqec7/Qd/6DvybDuUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nRwFCjiY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.4
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012004.outbound.protection.outlook.com [52.101.43.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF88606A324;
	Mon,  7 Dec 2026 13:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AF88606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nRwFCjiY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zS4P03EBspgqFGXJvBIXwCfFNtLUvHEEtE1u8Akz1UzwxErosWH6wtf2mjJnzFs00Wc7C/6hHoBAo4laaT64BN+EWWC1HnzxwLRoM6OJbbGr3cUSIQaYshVGqXNYLoJenABCjrkJN9hWz5mlFkDKPOVOHzSajmhATXeswQh09MgN0GpQT2buSeN+H/XiG27dgF6B9dN+fFN85r38VCbWcmxZYNNxAFkPIInbiWGYx2XmMZk1Ic6v6JRBjPheeIMxU3SNThr5ha2yJYYVY5uk212npFLSskl2t5uRwohjrcxr1VIoErhZJp7NHBv+SMTWCYjKINLtHLz/Cj5bbB22hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PkqLRn8AYKrnBIeHV7eZvV8dbVZrEWvj032JZo6MhcA=;
 b=MgBEEp2+MuH4yY+5TEGyc2zjH7UVLwFQy2b2EU1iZb39eTJgD+B4oj9dShbCThBokvXVOT0gi0KdSveT9lPbgiH9ef75YTRD5cfJEyVN4QqXvWQfU/C8S5GvQg1csPdAhqHHLRx6nNnEIk0D8M5QiK+Juv2B6upXCg3AtoHoNxgU2XTHt8F8Ct7JThzZjmV7I4Ou+OCl8QQwKScvsMGTWawIs9burhje0D2AczyKSxcpLsr6gP8qb3SglIu1AC9+KyfFilrjtLo5ZtjtMpQgUF5Qy4Uyje7c02QeM+UQ2wakndfayyp5NCWwebuDpcvfEDQtisl+2vTmXtwiXTHXrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PkqLRn8AYKrnBIeHV7eZvV8dbVZrEWvj032JZo6MhcA=;
 b=nRwFCjiYRniUoTvAdaDpapb25zEyR/zi59Xz8GEaQeb/+eCRMSyCfbAsgDckouiPIyyo7rvBlGSUszqAU6XPqwG+NgvmFZneAbQEJ490mNhaScStL4uPfWOn0KfrnAeJHxzUzk/bJxcaVtMyMYwTQaDSeE8Snd75BwZhD9piZrE=
Received: from BN9PR12MB5259.namprd12.prod.outlook.com (2603:10b6:408:100::17)
 by CH3PR12MB9195.namprd12.prod.outlook.com (2603:10b6:610:1a3::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 13:22:01 +0000
Received: from BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed]) by BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:22:01 +0000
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
Subject: Re: [RFC PATCH 07/10] mm/migrate: no filesystem reclaim under the
 batch's folio locks
Thread-Topic: [RFC PATCH 07/10] mm/migrate: no filesystem reclaim under the
 batch's folio locks
Thread-Index: AQHdgZ77LClkQ/bjKE6qqlrgfckbcrdRmKKA
Date: Mon, 7 Dec 2026 13:22:01 +0000
Message-ID: <172df6ad7052c794badde4f6ea879e953e36326b.camel@amd.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
	 <20261201141259.2124188-8-daniel1.byrne@intel.com>
In-Reply-To: <20261201141259.2124188-8-daniel1.byrne@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN9PR12MB5259:EE_|CH3PR12MB9195:EE_
x-ms-office365-filtering-correlation-id: 98e61428-0812-46a8-9490-08df5465141e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|7416014|23010399003|366016|11063799006|5023799004|4143699003|6133799003|22082099003|18002099003|261021121427099003|10067099003|56012099006|261102130727099003|261028144727099003|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info:
 qqjlAQn7ODaMN5W0v292+/gNlZSRgxC081o5m8/mGjR+Ki3GVBDgXYHi1cQJmzco4RSDHMmErSEN8QIYAJYqqfqbYtSVtYGWejkukzsN1JH6MTX+B5Ze3zyG4TGwsysVc1yEC+xVd3Zh6wRBwmeWoGaAo4ILTpadenm2bde8CVnlBVj6NQiFHCB5xMRzOTvjuMglTNIciqrxrD6yBGd6OFdNfXlWD6yXjSO8dcnAITgjxSo2yYj7232Si7gJNYQX3UyrzvG27Zf2pPsEX/WREU3fUsHlbafNeWaJGl4vf0N+Q3Pe5bmcozM5n9odOrFjnZirQ1zfls5mYpF5Ai4HAwdrMTls9pX6Y+zIlu8lIQbrUeGvYN3IN7Y2MbSrNHKt/4rzd79IPOOyNL4W3urZ9hdP+HqJ7IEEznCId5jxzXFHkyAPo1ImGho3VUvXn09AiY0MfMPxtnSdvHTfdtIMWQkuYlp/PdsIr1Dh3NuMVwGebvNA6Fs5rtTPR/x0A07MmrlPUGYYVmRUi2me6A51ncsaNKpuq+sKqzK7ULJM/2qkRSAMYN1TzWsU41SdQwkmvgJtf+2cCy2BSvw78A8IRp2Xwzl1UAvXSL7EP2jWfhAsgYZT1erm6Py3RPTYwW8JMyEl/UDFOkDqyM2/uEVH5LUhb0INqWHePkqsdnOJyNyvEwMByd+aEBotI/g4m3qE
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR12MB5259.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(23010399003)(366016)(11063799006)(5023799004)(4143699003)(6133799003)(22082099003)(18002099003)(261021121427099003)(10067099003)(56012099006)(261102130727099003)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dVJoTEtaa3lTaCtxMmp6RjlLSVBHb0pGckprcVE0SkNQNElJU2JJKzhJaitS?=
 =?utf-8?B?VHlxZWlGaG9udThja3dmbzE0OHRWMnNXcXc0NnMxYmp5S0RxcDhxT0g5SHc3?=
 =?utf-8?B?UVNnd0JCQWdKV0dueHFQTFh6N1FMTVRnZStFMDZBZXozeFlBUVJSdUVROXVI?=
 =?utf-8?B?N2NXYkJUVHd1WVMwWFN0RVprN2YrNmFQck1SZnZaaVdwTkRFZjZZWGRJUDFB?=
 =?utf-8?B?R1JpVDFRMHJXblR0Z0pKSkt3WkVQdm5IL0RTaUQvVWIzVnd5b2hobzRHd3Zt?=
 =?utf-8?B?K1FEazJjelZZckV0SGpKTUJtZlpGMWd5bVZTSktWcUZXSVlsajg5bUxuN0Fy?=
 =?utf-8?B?dzFTMTNYZmNWbTdrRFN4cStqOWJBTy9CdHlReVFuVTNwaWFMa1NBWndGYitR?=
 =?utf-8?B?b0pFamNSTFlGOUlYaGRaemFOOGpxL3g1TjVWaEpXYUFLejhUdlY0WUxETnFh?=
 =?utf-8?B?QXdsZGVSY0J4R2N2bFpkaXpoS2RVUm5KTG9lK0hGb0NFOUxUc0pwdXBMREIr?=
 =?utf-8?B?cmg0TUhGRmRpL3AyRkUvL3hpbkNoYzViYmtteHVTdmZwV1grRXJOcmorY1Zt?=
 =?utf-8?B?VzhEblhwQVpTbXhWN0FyNEpndmh4ZTdtUnBNVlc3dDVVTVhKWnFUNXJkM2Mx?=
 =?utf-8?B?UDdrSEtUWHduVGtkZWJZdy9UeVFuWmxxRkNoVXIzQjNLQXd0MzJZUEV4YWlE?=
 =?utf-8?B?RHZBWGh2N2xveCs4R3BoZEdpUExZU0llQkYrSk5qOWVJWm5VSFVtRXFuNisy?=
 =?utf-8?B?RzVsWlR2S3Y2Vi95Zjlhclg4SzZRRitzU2NSYlBLcUMwNnpnaWJuMmdzelNO?=
 =?utf-8?B?K2d3b3BlZzVnQmE5TW8zZXE3bC9GQVNXU01KVVZqK3pCREV3MUVESFV5Y2t2?=
 =?utf-8?B?bmI1QkRXa0ZqcWVZbHJyd3g4bGowTXZYNDFiMkRjcTViY05WSWR1VVRXekJG?=
 =?utf-8?B?UU9nbXBFSlJURElxSlJBMVViSGdNRWp6aFlpTVp3VUVzeXIxQ05NTG9wSkhw?=
 =?utf-8?B?WENHekFPdTE5TlZlMnpDZFl3RERRTlNQWXZJRmVhK0kvUVpVd3lRakJ5eDFW?=
 =?utf-8?B?NjBoWG52ZE1oa0pGeU9SQW1HV01XdHBkOWo5TVNrU3MrdURHYTFRL0RIVHk4?=
 =?utf-8?B?OXorV3lJcGxnSjVISUNFdDVPYlZBU3R3US9lSkppSDNNRmFsNTJ5VHlIM29V?=
 =?utf-8?B?Y1hnbGZqckh6UE9PS0kvWlVQbC9QNHBIYVpBQnZ0cnhJV1IxMHJBaFhsSmY2?=
 =?utf-8?B?ZjNxMUZLMmtRbW5sMXI0dks0bVhDKzFqa2xiYXZHb1lUZHBydWx1TXlhRFAz?=
 =?utf-8?B?bHFLbnFNeU5lNlZnZk50Y056MEZsVFR2VVNrVm5HU1VrMTFOQTNYSnVEM1ZF?=
 =?utf-8?B?NHRqMStHUEczazc0UU5za1lKMnpDRVM4bW5jcGlVMnYrWmw3Q3RYVzJmNW5T?=
 =?utf-8?B?VTQwREtSNW1SWVhVQlcrL3E2SXNHRnltT3NRS3BhSWlTemgzbVV1WW5CdkFs?=
 =?utf-8?B?bkk4N0FiNUdMOFgxUU5YSExmZC95UUZ5K2NnVUNCdXNHM1AyYTVCWG5FU2RL?=
 =?utf-8?B?Y29Nclg1T2JtbEQ2L05OaTZSdjBrV0d1V1hPU3JvZUgvM0VMM2s5Q1lIWDln?=
 =?utf-8?B?aFh6QlJsOTVoMFlZYWdlUXdjVDhobG9UUEFwaDdwc3A2VHFnSWR0aFJkaDhQ?=
 =?utf-8?B?SGFEd29EVmdMK1BtaUNPT2VoTXoyYnk4aVhid3hHVEtpcTdvdkkrQ1czd2Ru?=
 =?utf-8?B?WklWWHdDU0s0aEVheFk1OW5PMTJlbnBwQ25sVThnbTJHUXdiTjNuQmFqajU1?=
 =?utf-8?B?R2d4cFdCOFlkc21pUHVEVU5jdTRoZnZuQzF4dDlyMmNkbmh3bXRtUHBTaXNK?=
 =?utf-8?B?anVxR1dLaENoa2VJajMxY2lkQmpGbGtRMCtkdU4zWDJKcVdWSGh0TURQVVRu?=
 =?utf-8?B?cVg1SHZFQklXOEVFTk5qTkNpZXhESjd5eUFQWWQvbUVFR3FyVTlMbVl5VUlp?=
 =?utf-8?B?RkpDTER1RTdtS0VpWkRxSEc3dVE3OFJHWERsMG1yaTVlT2tpRFdLcnh3WHJ5?=
 =?utf-8?B?OEppUnhGM2IwQkhpZTJWa3QvZmhnR0dMVHo5WFFJWGVpWk50UnkxT1NhVHhM?=
 =?utf-8?B?U0J1RTlsV24vNkd1eTFVMWN3RkNWdWxzYUU4bTVURmV2ZUhzMXNNZXB4MUtD?=
 =?utf-8?B?alo2NW8rUXp2bnBWMmxJc0dYbmwxa3dFZkp3VHdSdGQrTFpFb0dBcEt1UmJD?=
 =?utf-8?B?bVBVbEgvL2NTUWxOcXdWTjR1TitOam1QUU1tZFQwbGRkUjRkbE5rM3dUamJn?=
 =?utf-8?B?cFA0VUlwbVpXSHg2VHZya0JiMU9lVzd6aEZ5dEdZenBBdXhtRThwdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <8BE456FEF2E9DD4E966B8D39160948BF@namprd12.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 98e61428-0812-46a8-9490-08df5465141e
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 13:22:01.5260
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LBX++T9QFTvrmXnFM4sTqp00woY/2ZJjXNCpyYDIQHYMUbmNdrjN+73VGLiIeHCLV5FbwPYxiSLS9Lf69RxHhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9195

T24gVHVlLCAyMDI2LTEyLTAxIGF0IDA2OjEyIC0wODAwLCBEYW5pZWwgQnlybmUgd3JvdGU6DQo+
IA0KPiBtaWdyYXRlX29mZmxvYWRfYmF0Y2hfY29weSgpIGNhbGxzIHRoZSBwcm92aWRlciB3aXRo
IHRoZSBmb2xpb3Mgb2YgdGhlDQo+IGJhdGNoIGxvY2tlZC4gQSBwcm92aWRlciBtYXkgYWxsb2Nh
dGUgdGhlcmUuIEFuIGFsbG9jYXRpb24gdGhhdCBlbnRlcnMNCj4gZmlsZXN5c3RlbSByZWNsYWlt
IGNhbiBwcnVuZSBhbiBpbm9kZSB3aG9zZSB0cnVuY2F0ZSB0aGVuIHdhaXRzIGZvciBvbmUNCj4g
b2YgdGhvc2UgZm9saW9zLCBhbmQgdGhlIG1pZ3JhdGlvbiB3YWl0cyBmb3IgdGhlIGFsbG9jYXRp
b24uDQo+IA0KPiBDYWxsIHRoZSBwcm92aWRlciBpbiBhIG1lbWFsbG9jX25vZnNfc2F2ZSgpIHNj
b3BlLg0KPiANCj4gVGhpcyBpcyBhIGZpeCB0byAibW0vbWlncmF0ZTogYWRkIGNvcHkgb2ZmbG9h
ZCByZWdpc3RyYXRpb24NCj4gaW5mcmFzdHJ1Y3R1cmUiIGFuZCBpcyBtZWFudCB0byBiZSBmb2xk
ZWQgaW50byBpdC4NCj4gDQo+IFNpZ25lZC1vZmYtYnk6IERhbmllbCBCeXJuZSA8ZGFuaWVsMS5i
eXJuZUBpbnRlbC5jb20+DQo+IC0tLQ0KPiBBIGZpeCB0byBwYXRjaCAzLiBGb3IgZm9sZGluZyBp
bnRvIHY3Lg0KPiANCj4gIG1tL21pZ3JhdGVfY29weV9vZmZsb2FkLmMgfCA5ICsrKysrKysrKw0K
PiAgMSBmaWxlIGNoYW5nZWQsIDkgaW5zZXJ0aW9ucygrKQ0KPiANCj4gZGlmZiAtLWdpdCBhL21t
L21pZ3JhdGVfY29weV9vZmZsb2FkLmMgYi9tbS9taWdyYXRlX2NvcHlfb2ZmbG9hZC5jDQo+IGlu
ZGV4IDMzNWRiOGU4MDU1Ni4uM2QwNzg0YThmMDQ3IDEwMDY0NA0KPiAtLS0gYS9tbS9taWdyYXRl
X2NvcHlfb2ZmbG9hZC5jDQo+ICsrKyBiL21tL21pZ3JhdGVfY29weV9vZmZsb2FkLmMNCj4gQEAg
LTYsNiArNiw3IEBADQo+ICAjaW5jbHVkZSA8bGludXgvbWlncmF0ZV9jb3B5X29mZmxvYWQuaD4N
Cj4gICNpbmNsdWRlIDxsaW51eC9tbS5oPg0KPiAgI2luY2x1ZGUgPGxpbnV4L21vZHVsZS5oPg0K
PiArI2luY2x1ZGUgPGxpbnV4L3NjaGVkL21tLmg+DQo+ICAjaW5jbHVkZSA8bGludXgvc2xhYi5o
Pg0KPiAgI2luY2x1ZGUgPGxpbnV4L3NyY3UuaD4NCj4gICNpbmNsdWRlIDxsaW51eC9zdGF0aWNf
Y2FsbC5oPg0KPiBAQCAtMTIxLDExICsxMjIsMTkgQEAgRVhQT1JUX1NZTUJPTF9HUEwobWlncmF0
ZV9vZmZsb2FkX3JlYXNvbl9tYXNrX2Zvcm1hdCk7DQo+ICBpbnQgbWlncmF0ZV9vZmZsb2FkX2Jh
dGNoX2NvcHkoc3RydWN0IGxpc3RfaGVhZCAqZHN0X2JhdGNoLA0KPiAgICAgICAgICAgICAgICAg
c3RydWN0IGxpc3RfaGVhZCAqc3JjX2JhdGNoLCB1bnNpZ25lZCBpbnQgbnJfYmF0Y2gpDQo+ICB7
DQo+ICsgICAgICAgdW5zaWduZWQgaW50IG5vZnM7DQo+ICAgICAgICAgaW50IGlkeCwgcmM7DQo+
IA0KPiArICAgICAgIC8qDQo+ICsgICAgICAgICogVGhlIGJhdGNoJ3MgZm9saW9zIGFyZSBsb2Nr
ZWQuIEFuIGFsbG9jYXRpb24gb2YgdGhlIHByb3ZpZGVyJ3MNCj4gKyAgICAgICAgKiB0aGF0IHJl
Y2xhaW1zIGNvdWxkIHBydW5lIGFuIGlub2RlIHdob3NlIHRydW5jYXRlIHRoZW4gd2FpdHMgZm9y
DQo+ICsgICAgICAgICogb25lIG9mIHRoZW06IG5vIGZpbGVzeXN0ZW0gcmVjbGFpbSBmcm9tIGhl
cmUuDQo+ICsgICAgICAgICovDQo+ICsgICAgICAgbm9mcyA9IG1lbWFsbG9jX25vZnNfc2F2ZSgp
Ow0KPiAgICAgICAgIGlkeCA9IHNyY3VfcmVhZF9sb2NrKCZtaWdyYXRlX29mZmxvYWRfc3JjdSk7
DQo+ICAgICAgICAgcmMgPSBzdGF0aWNfY2FsbChtaWdyYXRlX29mZmxvYWRfYmF0Y2hfY29weV9m
bikoZHN0X2JhdGNoLCBzcmNfYmF0Y2gsIG5yX2JhdGNoKTsNCj4gICAgICAgICBzcmN1X3JlYWRf
dW5sb2NrKCZtaWdyYXRlX29mZmxvYWRfc3JjdSwgaWR4KTsNCj4gKyAgICAgICBtZW1hbGxvY19u
b2ZzX3Jlc3RvcmUobm9mcyk7DQo+ICAgICAgICAgcmV0dXJuIHJjOw0KPiAgfQ0KDQoNCkFncmVl
ZCwgDQpUaGlzIGxvb2sgc2ltaWxhciB0byBbMV0uIERhdmlkIG5vdGVkIGhlcmUsICJBbGxvY2F0
aW5nIGluIGEgTk9GUyBzY29wZQ0Kd291bGQgYmUgb25lIG9wdGlvbiwgYnV0IGl0IHdvdWxkIGhh
dmUgcmF0aGVyDQpiYWQgc2lkZSBlZmZlY3RzLCBzdWNoIGFzIGRpcmVjdCBjb21wYWN0aW9uIG5v
dCBtaWdyYXRpbmcgZmlsZSBmb2xpb3MNCmFuZCB0aGUgT09NIGtpbGxlciBub3QgYmVpbmcgaW52
b2tlZC4iDQoNClRvIGZpeCB0aGlzLCBJJ2xsIGRvY3VtZW50IHRoYXQgb2ZmbG9hZF9jb3B5IG11
c3Qgbm90IGVudGVyIGRpcmVjdCByZWNsYWltIA0KYW5kIGFsbG9jYXRlIHdpdGggR0ZQX05PV0FJ
VCBhbmQgcmV0dXJuIGVycm9yIHRvIGZhbGxiYWNrIHRvIENQVSBjb3B5IHBhdGguDQoNClsxXQ0K
aHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbGludXgtbW0vMjAyNjExMjQtbWlncmF0ZV9yZWNsYWlt
X2RlYWRsb2NrLXYyLTItMDNjYzE0N2UxZTM2QGtlcm5lbC5vcmcvDQo=
