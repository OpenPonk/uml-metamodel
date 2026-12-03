"
A profile application is used to show which profiles have been applied to a package.
"
Class {
	#name : 'OPUMLProfileApplication',
	#superclass : 'OPUMLElement',
	#instVars : [
		'applyingPackage',
		'isStrict',
		'appliedProfile'
	],
	#category : 'OpenPonk-UML-Metamodel-Packages',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Packages'
}

{ #category : 'accessing' }
OPUMLProfileApplication >> appliedProfile [
	"References the Profiles that are applied to a Package through this ProfileApplication."
	^ appliedProfile
]

{ #category : 'accessing' }
OPUMLProfileApplication >> appliedProfile: aProfile [
	"References the Profiles that are applied to a Package through this ProfileApplication."
	appliedProfile := aProfile
]

{ #category : 'accessing' }
OPUMLProfileApplication >> applyingPackage [
	"The package that owns the profile application."
	^ applyingPackage
]

{ #category : 'accessing' }
OPUMLProfileApplication >> applyingPackage: aPackage [
	"The package that owns the profile application."
	| anOldApplyingPackage |
	anOldApplyingPackage := applyingPackage.
	applyingPackage := aPackage.
	(OPUMLToOneLink on: self identity slot: #applyingPackage:)
		oppositeToMany: #profileApplications;
		updateFrom: anOldApplyingPackage to: applyingPackage
]

{ #category : 'initialization' }
OPUMLProfileApplication >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #DirectedRelationship.
	}
]

{ #category : 'initialization' }
OPUMLProfileApplication >> initializeSharedGeneralizations [
	sharedGeneralizations at: #Relationship put: (OPUMLRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #DirectedRelationship put: (OPUMLDirectedRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ProfileApplication put: self.
]

{ #category : 'accessing' }
OPUMLProfileApplication >> isStrict [
	"Specifies that the Profile filtering rules for the metaclasses of the referenced metamodel shall be strictly applied."
	^ isStrict ifNil: [ isStrict := false ]
]

{ #category : 'accessing' }
OPUMLProfileApplication >> isStrict: aBoolean [
	"Specifies that the Profile filtering rules for the metaclasses of the referenced metamodel shall be strictly applied."
	isStrict := aBoolean
]

{ #category : 'accessing - Relationship' }
OPUMLProfileApplication >> relatedElements [
	"Specifies the elements related by the Relationship."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity relatedElements ].
	collectedElements := OrderedCollection new.
	self appliedProfile ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self applyingPackage ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	^ collectedElements asArray
]

{ #category : 'accessing - DirectedRelationship' }
OPUMLProfileApplication >> sources [
	"Specifies the source Element(s) of the DirectedRelationship."
	self == self identity ifFalse: [ ^ self identity sources ].
	^ self applyingPackage ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]

{ #category : 'accessing - DirectedRelationship' }
OPUMLProfileApplication >> targets [
	"Specifies the target Element(s) of the DirectedRelationship."
	self == self identity ifFalse: [ ^ self identity targets ].
	^ self appliedProfile ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]
