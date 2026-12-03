"
An InterruptibleActivityRegion is an ActivityGroup that supports the termination of tokens flowing in the portions of an activity within it.
"
Class {
	#name : 'OPUMLInterruptibleActivityRegion',
	#superclass : 'OPUMLElement',
	#instVars : [
		'nodes',
		'interruptingEdges'
	],
	#category : 'OpenPonk-UML-Metamodel-Activities',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Activities'
}

{ #category : 'accessing - NamedElement' }
OPUMLInterruptibleActivityRegion >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLInterruptibleActivityRegion >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing - ActivityGroup' }
OPUMLInterruptibleActivityRegion >> containedEdges [
	"ActivityEdges immediately contained in the ActivityGroup."
	self == self identity ifFalse: [ ^ self identity containedEdges ].
	^ #(  )
]

{ #category : 'accessing - ActivityGroup' }
OPUMLInterruptibleActivityRegion >> containedNodes [
	"ActivityNodes immediately contained in the ActivityGroup."
	self == self identity ifFalse: [ ^ self identity containedNodes ].
	^ self nodes asArray
]

{ #category : 'accessing - ActivityGroup' }
OPUMLInterruptibleActivityRegion >> inActivity [
	^ (sharedGeneralizations at: #ActivityGroup) inActivity
]

{ #category : 'accessing - ActivityGroup' }
OPUMLInterruptibleActivityRegion >> inActivity: anActivity [
	(sharedGeneralizations at: #ActivityGroup) inActivity: anActivity
]

{ #category : 'initialization' }
OPUMLInterruptibleActivityRegion >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #ActivityGroup.
	}
]

{ #category : 'initialization' }
OPUMLInterruptibleActivityRegion >> initializeSharedGeneralizations [
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ActivityGroup put: (OPUMLActivityGroup newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #InterruptibleActivityRegion put: self.
]

{ #category : 'accessing' }
OPUMLInterruptibleActivityRegion >> interruptingEdges [
	"The ActivityEdges leaving the InterruptibleActivityRegion on which a traversing token will result in the termination of other tokens flowing in the InterruptibleActivityRegion."
	^ interruptingEdges ifNil: [ interruptingEdges := OPUMLToManyLinks on: self identity opposite: #interrupts: ]
]

{ #category : 'accessing' }
OPUMLInterruptibleActivityRegion >> interruptingEdges: anActivityEdge [
	"The ActivityEdges leaving the InterruptibleActivityRegion on which a traversing token will result in the termination of other tokens flowing in the InterruptibleActivityRegion."
	self interruptingEdges replaceAllWith: anActivityEdge
]

{ #category : 'accessing - NamedElement' }
OPUMLInterruptibleActivityRegion >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLInterruptibleActivityRegion >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLInterruptibleActivityRegion >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLInterruptibleActivityRegion >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLInterruptibleActivityRegion >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing' }
OPUMLInterruptibleActivityRegion >> nodes [
	"ActivityNodes immediately contained in the InterruptibleActivityRegion."
	^ nodes ifNil: [ nodes := OPUMLManyToManyLinks on: self identity opposite: #inInterruptibleRegions ]
]

{ #category : 'accessing' }
OPUMLInterruptibleActivityRegion >> nodes: anActivityNode [
	"ActivityNodes immediately contained in the InterruptibleActivityRegion."
	self nodes replaceAllWith: anActivityNode
]

{ #category : 'accessing' }
OPUMLInterruptibleActivityRegion >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - NamedElement' }
OPUMLInterruptibleActivityRegion >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing - ActivityGroup' }
OPUMLInterruptibleActivityRegion >> subgroups [
	"Other ActivityGroups immediately contained in this ActivityGroup."
	self == self identity ifFalse: [ ^ self identity subgroups ].
	^ #(  )
]

{ #category : 'accessing - ActivityGroup' }
OPUMLInterruptibleActivityRegion >> superGroup [
	"The ActivityGroup immediately containing this ActivityGroup, if it is directly owned by another ActivityGroup."
	self == self identity ifFalse: [ ^ self identity superGroup ].
	^ nil
]

{ #category : 'accessing - NamedElement' }
OPUMLInterruptibleActivityRegion >> visibility [
	^ (sharedGeneralizations at: #NamedElement) visibility
]

{ #category : 'accessing - NamedElement' }
OPUMLInterruptibleActivityRegion >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #NamedElement) visibility: aVisibilityKind
]
