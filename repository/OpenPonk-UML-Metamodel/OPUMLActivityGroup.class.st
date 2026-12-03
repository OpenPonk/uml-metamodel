"
ActivityGroup is an abstract class for defining sets of ActivityNodes and ActivityEdges in an Activity.
"
Class {
	#name : 'OPUMLActivityGroup',
	#superclass : 'OPUMLElement',
	#instVars : [
		'inActivity'
	],
	#category : 'OpenPonk-UML-Metamodel-Activities',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Activities'
}

{ #category : 'accessing - NamedElement' }
OPUMLActivityGroup >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityGroup >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing' }
OPUMLActivityGroup >> containedEdges [
	"ActivityEdges immediately contained in the ActivityGroup."
	self == self identity ifFalse: [ ^ self identity containedEdges ].
	^ #(  )
]

{ #category : 'accessing' }
OPUMLActivityGroup >> containedNodes [
	"ActivityNodes immediately contained in the ActivityGroup."
	self == self identity ifFalse: [ ^ self identity containedNodes ].
	^ #(  )
]

{ #category : 'operations - stubs' }
OPUMLActivityGroup >> containingActivityStub [
	"The Activity that directly or indirectly contains this ActivityGroup."
	
	"{OCL} result = (if superGroup<>null then superGroup.containingActivity()
else inActivity
endif)"
	
	self notYetImplemented

]

{ #category : 'accessing' }
OPUMLActivityGroup >> inActivity [
	"The Activity containing the ActivityGroup, if it is directly owned by an Activity."
	^ inActivity
]

{ #category : 'accessing' }
OPUMLActivityGroup >> inActivity: anActivity [
	"The Activity containing the ActivityGroup, if it is directly owned by an Activity."
	| anOldInActivity |
	anOldInActivity := inActivity.
	inActivity := anActivity.
	(OPUMLToOneLink on: self identity slot: #inActivity:)
		oppositeToMany: #groups;
		updateFrom: anOldInActivity to: inActivity
]

{ #category : 'initialization' }
OPUMLActivityGroup >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #NamedElement.
	}
]

{ #category : 'initialization' }
OPUMLActivityGroup >> initializeSharedGeneralizations [
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ActivityGroup put: self.
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityGroup >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityGroup >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityGroup >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityGroup >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityGroup >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing' }
OPUMLActivityGroup >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityGroup >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing' }
OPUMLActivityGroup >> subgroups [
	"Other ActivityGroups immediately contained in this ActivityGroup."
	self == self identity ifFalse: [ ^ self identity subgroups ].
	^ #(  )
]

{ #category : 'accessing' }
OPUMLActivityGroup >> superGroup [
	"The ActivityGroup immediately containing this ActivityGroup, if it is directly owned by another ActivityGroup."
	self == self identity ifFalse: [ ^ self identity superGroup ].
	^ nil
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityGroup >> visibility [
	^ (sharedGeneralizations at: #NamedElement) visibility
]

{ #category : 'accessing - NamedElement' }
OPUMLActivityGroup >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #NamedElement) visibility: aVisibilityKind
]
