Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796214702;
	b=2BSRMclP+J36omjSJ4JnNP2QzJZDwvk4IIf9fsLcbUwaf3Dl2YlFQht/Y27/MfzfEi/Y
	 bM5Z7IbSkOjG7j9Z06bk+Mnx1PwvBq8Vopy7FLcaF7DzLy2ecytitqN9O8CCoGxPTfSLv
	 naVWG6zbeT0OeOEs3qtGXbshMsOn4xOcDVqiUxoqVSfnA8HJW61zN6HXsOFYhXtvCVNHm
	 q5TwnfPgd3LSV467095nOycb5xxVlrDU/EASwdSRHB4kZrNMma3Obi+WbGZfmkwN1d/0u
	 jrgdzqwrkZ5iZdsG3h+U7/mKItCQ3ubVZtQyLZ4hwDNpT7eee3UCWovJovzIDg+HTJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214702;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=7+DCcAC76PC65y2xT+Ea0/hFZ2b1cIFJ8bhgGJgAbRs=;
	b=1ZYeIZ23Pl0NMwcGLsft2YdxK7qPIpQzp0pN0pV/08MA7dY8DEs32HjGeqPoqQohNMiR
	 QAUGOovAMlwm4miN3UkD3DoST9JQtBBTlP+cF1LcgD5jOTGNb5qdBVZh/HMHrGSyeWKcQ
	 8xC8ovlHyuCY2ykw9kEYQqMvXZVKp/crH50e2vTAKQ0IHWkKfqfx6lhQLgKIab+neSJFB
	 ZpMYSw0v6eSDkOU7YcXXnsyrd3XiTsxgxW3GI2Z4ZITQJDVXIHlcTgHekqSuXcb6XUgc8
	 i2T3dLmDppPydhMTYTeSQIJAAxFnU7dDGsXrfPrijiOYRty55L1wc4S974OBm9qPq+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=K6LjFjdB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.54
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010054.outbound.protection.outlook.com [52.101.201.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A11606A325;
	Wed,  2 Dec 2026 12:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88A11606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=K6LjFjdB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DHPyxjaGgXzR6Y7FkwtXS3tk65NW7kZ7CenIn33eVh+cRMXb4D+0YQF9UOF4OOMqhRzazozqqMKthAj/uvj+FP2XAX12xrZWrQbTIniwf6jP58iqfHvPKwjvdo/Ntn1YdVJ8sPbn4SGa3u6STrVzpuu339Cs1vQ9mUQv9Ee0RF0iRYqv8PSuaTNwuJpPsawVevzlm/FoQsn0HWH2SCFE3wxc6zH8wK09s2RAcy01zFIgvdF8AhzytNauU0EO+lpFV2f3f+R1WWkiSikhvCctYGAIak8SLHMConcF7VEK8pvXo1ozjQ3gy3Wqy2s3ny7qPcPutL9qspKVYTIwja0sLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7+DCcAC76PC65y2xT+Ea0/hFZ2b1cIFJ8bhgGJgAbRs=;
 b=gaTnDJLmhwg5fKPY+JSWC/Zu/hV4mJZJxD/07+XZLkHv1kHGJAhWk5DH61htJIumPef6c+ZbH8rAMViIbRPcS+co4TkcrhIk3zpq7voRrCbDLw1q/vRVVUSShevj15d1g0D+fy/FMwZ5Y+bU+VgWPRJ8o9QdRf4+fsRrkZkWY2D8FmpsRhidABDljwN969rSqQx21JScAJHPBvBouu+aB2Cs4fIG1JNdQpkXCKYVgg6Heu34fF/VGs2SZaaiD1CLRFosPz2exQSS+rU1iJgdJrVjRUplaiPEVKWQip6H/yJ/wJbZdYwMBFKy0inrK0hPl9uFGSMC1EJJwgsuYJHvEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7+DCcAC76PC65y2xT+Ea0/hFZ2b1cIFJ8bhgGJgAbRs=;
 b=K6LjFjdBa+BWb132Pzl+CDpxhzmz0fYRfh76CjdJ1YucnQLxnIRtgRbK6sFzB5fNPEPBANJWa1bBRBTuB1WC1cv8+h7qR1IWtDuVfM58FAXsPdgXgiW0Szn5EDuBKkWKdacdpLD5P9oC5/UM2w3CkSl3TAduFl7p1wZgGx+oFqE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY1PR12MB9697.namprd12.prod.outlook.com (2603:10b6:930:107::6)
 by DM4PR12MB7502.namprd12.prod.outlook.com (2603:10b6:8:112::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:31:35 +0000
Received: from CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d]) by CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 12:31:34 +0000
Message-ID: <1116a3ef-5219-47f0-8819-30b034c468e6@amd.com>
Date: Wed, 2 Dec 2026 18:01:26 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 4/4] dmaengine: zynqmp_dma: Add per-channel reset
 support
To: Golla Nagendra <nagendra.golla@amd.com>, Vinod Koul <vkoul@kernel.org>,
 Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Michal Simek <michal.simek@amd.com>,
 Michael Tretter <m.tretter@pengutronix.de>,
 Harini Katakam <harini.katakam@amd.com>,
 Shyam Pandey <radhey.shyam.pandey@amd.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, dmaengine@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, git@amd.com
References: <20261202-v_6_reset_series-v6-0-935f9338ea1e@amd.com>
 <20261202-v_6_reset_series-v6-4-935f9338ea1e@amd.com>
Content-Language: en-US
From: "Pandey, Radhey Shyam" <radheys@amd.com>
In-Reply-To: <20261202-v_6_reset_series-v6-4-935f9338ea1e@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN5P287CA0020.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:265::11) To CY1PR12MB9697.namprd12.prod.outlook.com
 (2603:10b6:930:107::6)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY1PR12MB9697:EE_|DM4PR12MB7502:EE_
X-MS-Office365-Filtering-Correlation-Id: 79b25996-63aa-4f65-a6b6-08df507033b3
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|4143699003|6133799003|261009223027099003|921020|18002099003|22082099003|56012099006|10067099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261028144727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	BN+7yBwu15M+hF+p7hd+HnuXreSRVqZ67HRufWLYmiX+Vn8PpzIL4Yd4+OV7Bcvlsw3Jf3KjPN1j/g/rMOZrsvCDVSIPv42v+UqdjbpNRlMw/fD7STJG3CvPR5gXX19p9cVZ2ADwjGXHRzT3rTSHq3a25t/buKx1UPykw0K8C6YmpXaF+RD0/QA7f17HAVKhHv7d/e976poelub26A2PZskQgr+Vr2sNZWLVnjFdf0UQ0Tv0L8ARGkzE3lP2U4CTejyV8ChdugDEfqOIsYUzQnIQXpVB1fg/MjQ0AaXQC2EUENprY1jIwaxzm8wuXN1Lf8yvEabD1WV8y5yiyRvlF76+zSxttzt5t+Vwr+UQPx9MHE/A8F59Jwf3d/VY9l6yNO5qlJHtIiVSZmv4R/iVu2AYPRbM0lXKro05nI70NIhNxT2NBcBCNoj/S3RWNaNXDbalMm64Z7EO7WOnzHSHRPrzf2zzOclnrhAT4Iw+0PkhL6R/kjGYIuPDx72Y5UeHRe2AHe4eZqv9Z7Sv9TT6jV9pb5hsMzLVb1ZjiNReJ+LlrOiimaLwGd0fVdYvgVn2RC8Kidv8YhpMkf7CZdYlHQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY1PR12MB9697.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(921020)(18002099003)(22082099003)(56012099006)(10067099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261028144727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cmdhWlVya3VvWmxMcEg4eEY1SjkwTUpQd3Y1UXc0RVRZT2xKWncwNmYzaWd3?=
 =?utf-8?B?OTFXQ0hnYW9LRXBlSEhWUE1yTTFvb2dIc01aRGlOcnd3dEE2QU5oSTcvczVR?=
 =?utf-8?B?TUg1c2JrOGRjdzlwczhZUFRJTDhJZmhoK0ZmMHpmWmdFa0NJREQwbDJoY05v?=
 =?utf-8?B?UXRqalBmdGZuWWlRdGVJdGNIdmpNRFNLZjZQd3pCOTVERlcyVThvWlI5Uklr?=
 =?utf-8?B?NnBEanI5Q1ovOFZ0Nk9tN3d4SHJraW5xeFFXZ3pPVXNtbHVCbnJ6QkxUS3A0?=
 =?utf-8?B?WkNyTEExekdTNU9lUVc1a1N3Um96Nk9BQkJPcDFGUnd4dXIrNzg4dEN2eHNy?=
 =?utf-8?B?WFRFb21GV25nemdyVTRTeVV0czB0bjNJK0dOTG93ZW9SRm5sUDZtRC9EQ0ZZ?=
 =?utf-8?B?WWxFNm5xRUVvbXpGbHdLeXhGdkJ5bkhzdUVDRlBYYmhzUk1WejJvRDFlS2hL?=
 =?utf-8?B?Uk9mekhuWVVGSjRqcWJ1bnQ5U1c5emxKeGl0RmZwZm1IUXpUcGxxb2RDZi9a?=
 =?utf-8?B?U05aRXIzM1VsTC9EK0hFOFBWUXpHd2hKakp1ZXQzRmJUZEVNR1V5eTBVTVZI?=
 =?utf-8?B?Mkp1QzJnSFppYmMyYktVcVY4dFhBRFVuMS9aQnlpQjltSlJNdUw1TGs1NmxZ?=
 =?utf-8?B?TUV2cHI1eEE4b2cyWFJiSC9mSzdMTHNzZTIyYnhZbGk2QWsvZWp0b25pTE43?=
 =?utf-8?B?bFhyZ256RmxzeWczbHVxMDk0bXd5S09HTEFyeUhoVUxzSHY1WUtBZW1BVzVI?=
 =?utf-8?B?YzgyU1hCV2NNTGNBVWdOWXB2VUU1Q1l6M2w1NHo5Y0V6ekZ5eFRldjZ2UndB?=
 =?utf-8?B?c1Ewc3VENEZRYlh6c0l6Z3hZWHVCZ3Fzb0VoOTVVcFdhUHA1K2dtcmtsS3pX?=
 =?utf-8?B?cThQWVpKWnAwS3NFeVc4d251WS9xNWRwUjJ2YWtUQ2lrTlgxa0xlOU1pL1pa?=
 =?utf-8?B?OWJzN0c5dklsQnlwelhIL0JWZjlrbTFZL1pVcGdyQ1IzMEZlSzZWK081MmIx?=
 =?utf-8?B?NEJVM2M5WDNsZGIxUS9UdXVDb0MxaDNUdytxa2ZHNDlWNHkycTJ1MmpWdFBx?=
 =?utf-8?B?SVBnWWNZV1RsZTgwYlE4RUk0NFF2SnlKVXFvcU90bWwyZktYb0U5Q1VZTkNT?=
 =?utf-8?B?U1VoRjFZNEFtdHVHaCtUZk9yQ05KSFJtK3pXdjhTQWFFN0N3ZmlSSXRKSkQ2?=
 =?utf-8?B?NjI2RnVrWldUYWRjaFNVOElrNU5xQUpsOHI4MjZrNExXWXFRamtyaTRGWHZv?=
 =?utf-8?B?ME96QXlENC9qK0FNelh6aGJPeVdPc0srWFlWSWtjWnRHeVVYR0NmemM1d1U5?=
 =?utf-8?B?OGpDTURKSmVjWGtlTlA5b1Y3QmppeWNzZVZBc2d2UExYQ1VhcDFPcVFzYzhM?=
 =?utf-8?B?eXFuc1RFM2Z3M3p4R2dLbkRRMUp2YU1La0tLREs5L0VoUVFMTWNsODF1blg5?=
 =?utf-8?B?N2RsbUdZOU9SblAwZEFpQmZrQzg3VmxWU01HU01KVkY4V0NObHB0SFhCUkZU?=
 =?utf-8?B?N3NhT1J3U2VQWHpZTjFiWUd3a2tuTnlmMERkYkFINUJtSXJVSGVIVklBRW9t?=
 =?utf-8?B?d21rUm1TUldyMzV1OVE5NTFuYWNDeXVQcVRBcWhKUUFZYXE3MEFiQ1VoYW9T?=
 =?utf-8?B?V3pGQXVjV05pZmdmQ0paWjFIMlJhVXUrMHIxT3FYNEM3cjRLQnBCRE4vVnQv?=
 =?utf-8?B?T0FWa0ZmZVI1dTlCaXljMGRWTm9FdjVQeWNrNGYxUVJNK2RjTGxnSTJlcVh6?=
 =?utf-8?B?RGh1bnFjeHh1QXVHK3JvTTZrUHpHZ3FVZ3l2a2F1N0JDY2hKSllwWXVKbWht?=
 =?utf-8?B?TVh3eXRGbDZ3eE1ESXZwZ01UdE9pc2JCV3poc0FXUXhHL1RoYjhOays5M0F5?=
 =?utf-8?B?L0NGTy9GTzVaUTdWN1lLMkpQVzVSTStueTJHTUJTTDJCWHc2Wnh3R01XU3Uy?=
 =?utf-8?B?WTdCdkcxazIzTVllZkJoK285VnRxcitUdHV0bWVDMGtqVTgzYlhpMnBJUVBq?=
 =?utf-8?B?M3VmM3RXVUhBTktnYTJIU0g2aVhlTkdQNDJMTVBFbU02NnM3MUlRMDhncGpy?=
 =?utf-8?B?V0l6eXNBVmxzS2Q4RGZuMFhNeTZUOWdxdUNQd3owakxnU2xMakMrekJhZmdL?=
 =?utf-8?B?TS94ZE5KOFJFSktZZHJZVmpHSzlHVmdzK08zQ3JtUklMc0lzaTFDVlNqLzNH?=
 =?utf-8?B?aHNRM05nMDM3bytraUtNdW13RlVZN2Q1SGs4SitzRHpsK05BTWFTN09pS3ZS?=
 =?utf-8?B?emI1OU91QmI5T1lFY3lZQUVCdU9GTWRtV2t0em5xUlpzRWhiWHE1TlQrYmho?=
 =?utf-8?Q?zYAl2VzNeZS4aBOm6m?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 79b25996-63aa-4f65-a6b6-08df507033b3
X-MS-Exchange-CrossTenant-AuthSource: CY1PR12MB9697.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:31:34.6385
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pd0SLNX2KR1lQ1QRMSZxI81D/wzHckNAj/Hf8UX965cvYDeOMWEXZDdKeq8wS9TN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7502

On 12/2/2026 5:35 PM, Golla Nagendra wrote:
> Versal Gen2 and Versal Net expose a dedicated reset line per ZDMA
> channel. Trigger a reset pulse during probe using
> device_reset_optional().
> 
> The binding requires resets for Versal Gen2 and Versal Net and forbids
> them for the legacy xlnx,zynqmp-dma-1.0 compatible. Since the same probe
> path serves all three, use device_reset_optional() to reset the channel
> when a reset is described while allowing legacy devices to continue
> probing.
> 
> The binding's per-compatible reset requirements are validated by
> dtbs_check, so duplicating the compatible-specific check in the driver
> is unnecessary.
> 
> Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>

Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Thanks!
> ---
>   drivers/dma/xilinx/zynqmp_dma.c | 6 ++++++
>   1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
> index dd6679266d3e..1fd6e668604c 100644
> --- a/drivers/dma/xilinx/zynqmp_dma.c
> +++ b/drivers/dma/xilinx/zynqmp_dma.c
> @@ -19,6 +19,7 @@
>   #include <linux/clk.h>
>   #include <linux/io-64-nonatomic-lo-hi.h>
>   #include <linux/pm_runtime.h>
> +#include <linux/reset.h>
>   
>   #include "../dmaengine.h"
>   
> @@ -930,6 +931,11 @@ static int zynqmp_dma_chan_probe(struct zynqmp_dma_device *zdev,
>   	if (IS_ERR(chan->regs))
>   		return PTR_ERR(chan->regs);
>   
> +	err = device_reset_optional(&pdev->dev);
> +	if (err)
> +		return dev_err_probe(&pdev->dev, err,
> +					     "failed to reset channel\n");
> +
>   	chan->bus_width = ZYNQMP_DMA_BUS_WIDTH_64;
>   	chan->dst_burst_len = ZYNQMP_DMA_MAX_DST_BURST_LEN;
>   	chan->src_burst_len = ZYNQMP_DMA_MAX_SRC_BURST_LEN;
> 

