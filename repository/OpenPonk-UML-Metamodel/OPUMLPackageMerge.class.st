"
A package merge defines how the contents of one package are extended by the contents of another package.
"
Class {
	#name : 'OPUMLPackageMerge',
	#superclass : 'OPUMLElement',
	#instVars : [
		'receivingPackage',
		'mergedPackage'
	],
	#category : 'OpenPonk-UML-Metamodel-Packages',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Packages'
}

{ #category : 'initialization' }
OPUMLPackageMerge >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #DirectedRelationship.
	}
]

{ #category : 'initialization' }
OPUMLPackageMerge >> initializeSharedGeneralizations [
	sharedGeneralizations at: #Relationship put: (OPUMLRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #DirectedRelationship put: (OPUMLDirectedRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #PackageMerge put: self.
]

{ #category : 'accessing' }
OPUMLPackageMerge >> mergedPackage [
	"References the Package that is to be merged with the receiving package of the PackageMerge."
	^ mergedPackage
]

{ #category : 'accessing' }
OPUMLPackageMerge >> mergedPackage: aPackage [
	"References the Package that is to be merged with the receiving package of the PackageMerge."
	mergedPackage := aPackage
]

{ #category : 'accessing' }
OPUMLPackageMerge >> receivingPackage [
	"References the Package that is being extended with the contents of the merged package of the PackageMerge."
	^ receivingPackage
]

{ #category : 'accessing' }
OPUMLPackageMerge >> receivingPackage: aPackage [
	"References the Package that is being extended with the contents of the merged package of the PackageMerge."
	| anOldReceivingPackage |
	anOldReceivingPackage := receivingPackage.
	receivingPackage := aPackage.
	(OPUMLToOneLink on: self identity slot: #receivingPackage:)
		oppositeToMany: #packageMerges;
		updateFrom: anOldReceivingPackage to: receivingPackage
]

{ #category : 'accessing - Relationship' }
OPUMLPackageMerge >> relatedElements [
	"Specifies the elements related by the Relationship."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity relatedElements ].
	collectedElements := OrderedCollection new.
	self mergedPackage ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self receivingPackage ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	^ collectedElements asArray
]

{ #category : 'accessing - DirectedRelationship' }
OPUMLPackageMerge >> sources [
	"Specifies the source Element(s) of the DirectedRelationship."
	self == self identity ifFalse: [ ^ self identity sources ].
	^ self receivingPackage ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]

{ #category : 'accessing - DirectedRelationship' }
OPUMLPackageMerge >> targets [
	"Specifies the target Element(s) of the DirectedRelationship."
	self == self identity ifFalse: [ ^ self identity targets ].
	^ self mergedPackage ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]
